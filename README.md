godot-clap-host-example
=======================

Simple example Godot project that uses [godot-audio-plugin-host](https://github.com/nonameentername/godot-audio-plugin-host/) and [godot-clap-host](https://github.com/nonameentername/godot-clap-host/).

Currently works with Godot v4.8 stable release.

The default layout uses `Nekobi` (`/usr/lib/clap/Nekobi.clap#studio.kx.distrho.Nekobi` from `dpf-plugins-clap`), or you can select any installed CLAP plugin in the **Audio Plugins** dock.

build
-----

1. Download dependencies
```
godot --headless -s package.gd install
```

2. Import godot resources
```
godot --headless --import
```
