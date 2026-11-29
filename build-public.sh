#!/bin/sh
# Build twice in the offline launcher and write a reproducibility manifest.
set -eu

fail() {
    printf '%s\n' "$1" >&2
    exit 1
}

[ "$#" -eq 2 ] || fail 'Usage: ./build-public.sh GENERATOR EMPTY_OUTPUT_DIRECTORY'

source_dir=$(CDPATH='' cd -- "$(dirname -- "$0")" && pwd -P)
binary=$(/usr/bin/realpath -e -- "$1") || fail 'Generator path does not exist.'
output=$(/usr/bin/realpath -e -- "$2") || fail 'Output directory does not exist.'
if [ ! -f "$binary" ] || [ ! -x "$binary" ]; then
    fail 'Generator must be an executable regular file.'
fi
[ -d "$output" ] || fail 'Output must be a directory.'
case "$output/" in
    /|"$source_dir/"* ) fail 'Choose an output directory outside the source checkout.' ;;
esac
first_entry=$(/usr/bin/find "$output" -mindepth 1 -maxdepth 1 -print -quit)
[ -z "$first_entry" ] || fail 'Output directory must be empty.'
size=$(/usr/bin/stat -c '%s' -- "$binary")
[ "$size" = '61145248' ] || fail 'Generator size differs from the reviewed release.'
digest=$(/usr/bin/sha256sum < "$binary")
[ "${digest%% *}" = '94cc3c468e7ed34b560fcb4c85eccc618f402cdbc4da606ecec54ef280bce3ef' ] ||
    fail 'Generator digest differs from the reviewed release.'

run_build() {
    /usr/bin/timeout 1200 /usr/bin/bwrap \
        --unshare-user --unshare-pid --unshare-net --unshare-ipc \
        --die-with-parent --new-session --clearenv --cap-drop ALL \
        --ro-bind "$binary" /hugo --ro-bind "$source_dir" /site --bind "$output" /work \
        --proc /proc --dev /dev --chdir /site \
        --setenv HOME /work --setenv TMPDIR /work \
        --setenv HUGO_SECURITY_HTTP_URLS none --setenv HUGO_SECURITY_EXEC_ALLOW none \
        --setenv HUGO_RESOURCEDIR /work/resources \
        --remount-ro /dev --remount-ro / \
        -- /hugo build --source /site --noBuildLock --destination "/work/$1" \
        --cacheDir /work/cache --environment production < /dev/null >&2
}

run_build public-a
run_build public-b
if [ ! -f "$output/public-a/index.html" ] || [ ! -f "$output/public-b/index.html" ]; then
    fail 'A public build did not produce its home page.'
fi
/usr/bin/diff -qr "$output/public-a" "$output/public-b" >&2
(
    cd -- "$output/public-a"
    /usr/bin/find . -type f -print0 > "$output/files.unsorted"
    LC_ALL=C /usr/bin/sort -z "$output/files.unsorted" > "$output/files.sorted"
    /usr/bin/xargs -0 -r /usr/bin/sha256sum -- < "$output/files.sorted" > "$output/files.sha256"
)
rm -- "$output/files.unsorted" "$output/files.sorted"
/usr/bin/sha256sum < "$output/files.sha256"
