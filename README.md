About openscad-feedstock
========================

Conda package of the OpenSCAD command line, built headless (no Qt GUI, no
OpenGL), for the `realthunder` channel. ThunderealCAD's OpenSCAD import runs
it as an external program to turn `.scad` files into CSG; it is optional, and
no ThunderealCAD package depends on it.

Home: https://openscad.org/

Upstream source: https://github.com/openscad/openscad

Package license: GPL-2.0-or-later

Feedstock license: BSD-3-Clause (LICENSE.txt)

Installing
----------

```
conda install -c realthunder -c conda-forge openscad
```

ThunderealCAD finds `openscad` on the environment's PATH; otherwise set its
path in the OpenSCAD workbench preferences.

Status
------

The recipe is being prepared; no package has been published yet.
