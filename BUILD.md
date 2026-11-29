# Build the public site locally

After review of the build script, create an empty output directory outside the
source checkout. Pass the path to the reviewed generator executable and the
empty directory to the script.

    ./build-public.sh /path/to/generator /path/to/empty-output

The script verifies the executable, builds the site twice in strict production
mode and compares the two directory trees byte for byte. The launcher runs
with networking disabled. Build messages appear on standard error. A successful
run prints one SHA-256 digest of the sorted file manifest on standard output.
The manifest is in the output directory as `files.sha256`, next to the
matching `public-a/` and `public-b/` trees. Use `public-a/` as the finished
public output after publication is cleared.
