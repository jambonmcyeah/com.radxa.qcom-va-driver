# Flatpak package of qcom-va-driver

[qcom-va-driver](https://github.com/jambonmcyeah/qcom-va-driver) gives programs
hardware video decoding and encoding on Qualcomm devices through VA-API. Flatpak
programs can't use the driver of the system, so this packages it as an extension
of the freedesktop runtime. Only for 64-bit ARM.

## Install

    flatpak remote-add --if-not-exists qcom-va-driver https://jambonmcyeah.github.io/com.radxa.qcom-va-driver/qcom-va-driver.flatpakrepo
    flatpak install qcom-va-driver org.freedesktop.Platform.GL.qcom-va//25.08

Flatpak only loads the graphics extensions it is told to. Set this for the whole
session, for example in `/etc/environment`, and log in again:

    FLATPAK_GL_DRIVERS=qcom-va:default:host

`default` is Mesa and has to stay in the list.

- The kernel needs the patches from the driver's `patches` folder.
- The program needs access to `/dev/video*` and `/dev/dma_heap`, which
  `--device=all` gives.
- The extension only works in programs that use a runtime version it was built
  for, currently 25.08.

## Maintain

- New driver version: change `commit` in the manifest.
- New runtime version: add it to `runtimes` in `build.sh`.

Every push to `main` builds, signs and publishes the repository on GitHub Pages.
It is signed with the key in the secret `GPG_PRIVATE_KEY`. To build it locally,
run `./build.sh <url>`.
