# BaseTemplateTweak

A minimal Theos MobileSubstrate tweak template for iOS. It keeps the compile/package scaffolding intact and removes the app-specific logic so it can be reused as a clean starting point for any future tweak.

## Included files

- `Tweak.xm`: a neutral starter hook that registers a preference and logs app launch.
- `Makefile`: Theos build configuration for a tweak target.
- `control`: Debian package metadata for packaging.
- `BaseTemplateTweak.plist`: bundle filter placeholder for the target app.
- `BaseTemplateTweak.entitlements`: placeholder entitlements file.

## Build

```bash
make
```

## Package and install

```bash
make package
make install
```

## Customize this template

1. Update the filter bundle and executable names in `BaseTemplateTweak.plist`.
2. Update the package metadata in `control`.
3. Replace the sample `UIApplication` hook in `Tweak.xm` with the actual method you want to hook.
4. Adjust `Makefile` only if you need additional frameworks or non-default build settings.

## Important note

Theos does not support project folders that contain spaces in the path. If your workspace path includes spaces, build from a symlink or rename the folder first.
