Builds the Linux zip of the port `clspv` in Debian 13, so it also runs on older distributions.

```sh
podman build -t clspv-build tools/clspv
mkdir -p ~/clspv-build
podman run --rm -v ~/clspv-build:/work:Z clspv-build
```

Upload `~/clspv-build/clspv-<version>-linux-x64.zip` to the release `clspv-<version>` and put its SHA512 into `ports/clspv/portfile.cmake`.
