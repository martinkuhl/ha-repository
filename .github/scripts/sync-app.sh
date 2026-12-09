#!/usr/bin/env bash
# Copy an app's Home Assistant files from its own repository into this one.
#
# Usage: .github/scripts/sync-app.sh <app> [ref]
#   app  a key under "addons" in .addons.yml
#   ref  tag or branch of the app repository; default: its newest release,
#        pre-releases included
#
# The app repository keeps the files in <target>/, the same folder name as
# here. With DRY_RUN=1 the differences are printed and nothing changes;
# otherwise the copy is committed and pushed.
# Needs git, gh (GH_TOKEN), yq (mikefarah), docker and rsync.
set -euo pipefail

FILES=(config.yaml DOCS.md README.md CHANGELOG.md icon.png logo.png apparmor.txt)

fail() {
  echo "::error::$*" >&2
  exit 1
}

app="${1:-}"
ref="${2:-}"
[[ "${app}" =~ ^[a-z0-9_]+$ ]] || fail "Usage: sync-app.sh <app> [ref]"

repository="$(APP="${app}" yq '.addons[strenv(APP)].repository' < .addons.yml)"
target="$(APP="${app}" yq '.addons[strenv(APP)].target' < .addons.yml)"
[[ "${repository}" =~ ^[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+$ && "${target}" =~ ^[a-z0-9_]+$ ]] \
  || fail "Unknown app '${app}', see .addons.yml"
url="https://github.com/${repository}.git"

if [[ -z "${ref}" ]]; then
  ref="$(gh release list --repo "${repository}" --exclude-drafts --limit 1 \
    --json tagName --jq '.[0].tagName')"
fi
[[ "${ref}" =~ ^[0-9A-Za-z._][0-9A-Za-z._/-]*$ ]] || fail "Invalid ref '${ref}'"

work="$(mktemp -d)"
trap 'rm -rf "${work}"' EXIT
git -c advice.detachedHead=false clone --quiet --depth 1 --branch "${ref}" "${url}" "${work}/repo"
source_dir="${work}/repo/${target}"
[[ -f "${source_dir}/config.yaml" ]] \
  || fail "${repository}@${ref} has no ${target}/config.yaml"

name="$(yq '.name' < "${source_dir}/config.yaml")"
version="$(yq '.version' < "${source_dir}/config.yaml")"
image="$(yq '.image' < "${source_dir}/config.yaml")"
[[ "${image}" != "null" ]] || fail "${target}/config.yaml has no image"

# A release tag must match the version it ships.
if git ls-remote --exit-code --tags "${url}" "refs/tags/${ref}" > /dev/null; then
  [[ "${ref#v}" == "${version}" ]] \
    || fail "Tag ${ref} does not match ${target}/config.yaml version ${version}"
fi

# Home Assistant pulls <image>:<version>, so it must exist for every arch.
arches="$(yq '.arch[]' < "${source_dir}/config.yaml")"
[[ -n "${arches}" ]] || fail "${target}/config.yaml lists no arch"
for arch in ${arches}; do
  reference="${image//\{arch\}/${arch}}:${version}"
  docker manifest inspect "${reference}" > /dev/null \
    || fail "Image ${reference} not found, has the release finished?"
  echo "Found ${reference}"
done

stage="${work}/stage"
mkdir -p "${stage}"
for file in "${FILES[@]}"; do
  if [[ -f "${source_dir}/${file}" ]]; then
    cp "${source_dir}/${file}" "${stage}/"
  fi
done
if [[ -d "${source_dir}/translations" ]]; then
  cp -R "${source_dir}/translations" "${stage}/"
fi

current="${target}"
if [[ ! -d "${current}" ]]; then
  current="${work}/empty"
  mkdir -p "${current}"
fi
if diff -r "${current}" "${stage}" > /dev/null; then
  echo "${target}/ is up to date with ${repository}@${ref} (${version})"
  exit 0
fi

if [[ "${DRY_RUN:-0}" == "1" ]]; then
  echo "Dry run, ${target}/ would change like this:"
  diff -ruN "${current}" "${stage}" || true
  exit 0
fi

rsync -a --delete "${stage}/" "${target}/"
git add -A -- "${target}"
git -c user.name="github-actions[bot]" \
  -c user.email="41898282+github-actions[bot]@users.noreply.github.com" \
  commit --quiet -m "Bump ${name} to ${version}" -m "Copied from ${repository}@${ref}."
git pull --rebase --quiet
git push --quiet
echo "Committed ${target}/ from ${repository}@${ref} (${version})"
