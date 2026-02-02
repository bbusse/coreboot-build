# coreboot build container

## Build build-container
```
$ podman build -t coreboot-build -f Containerfile
```

## Build coreboot image
```
$ podman run coreboot-build
```
