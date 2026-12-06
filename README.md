About openscad-feedstock
========================

Feedstock license: [BSD-3-Clause](https://github.com/Thundereal/openscad-feedstock/blob/main/LICENSE.txt)

Home: https://openscad.org/

Package license: GPL-2.0-or-later

Summary: OpenSCAD's command line, without its GUI, for ThunderealCAD's OpenSCAD import

Development: https://github.com/openscad/openscad

Documentation: https://openscad.org/documentation.html

OpenSCAD, the programmer's solid 3D CAD modeller, built headless: the
command-line program only, with no Qt GUI and no OpenGL, so that it can
sit next to any Qt in an environment. ThunderealCAD's OpenSCAD import
runs it as an external program to turn .scad files into CSG.


Current build status
====================


<table><tr>
    <td>GitHub Actions</td>
    <td>
      <a href="https://github.com/Thundereal/openscad-feedstock/actions/workflows/conda-build.yml">
        <img src="https://github.com/Thundereal/openscad-feedstock/actions/workflows/conda-build.yml/badge.svg?event=push&branch=main">
      </a>
    </td>
  </tr>
</table>

Current release info
====================

| Name | Downloads | Version | Platforms |
| --- | --- | --- | --- |
| [![Conda Recipe](https://img.shields.io/badge/recipe-openscad-green.svg)](https://anaconda.org/realthunder/openscad) | [![Conda Downloads](https://img.shields.io/conda/dn/realthunder/openscad.svg)](https://anaconda.org/realthunder/openscad) | [![Conda Version](https://img.shields.io/conda/vn/realthunder/openscad.svg)](https://anaconda.org/realthunder/openscad) | [![Conda Platforms](https://img.shields.io/conda/pn/realthunder/openscad.svg)](https://anaconda.org/realthunder/openscad) |

Installing openscad
===================

Installing `openscad` from the `realthunder` channel can be achieved by adding `realthunder` to your channels with:

```
conda config --add channels realthunder
conda config --set channel_priority strict
```

How to use
----------

<details>
<summary>With conda</summary>

```
conda install openscad
```

</details>

<details>
<summary>With mamba</summary>

```
mamba install openscad
```

</details>

<details>
<summary>With pixi</summary>

```
# for adding to your local project
pixi add openscad
# for installing globally
pixi global install openscad
```

</details>

Search package versions
-----------------------

It is possible to list all of the versions of `openscad` available on your platform:

<details>
<summary>With conda</summary>

```
conda search openscad --channel realthunder
```

</details>

<details>
<summary>With mamba</summary>

```
mamba search openscad --channel realthunder
```

</details>

<details>
<summary>With pixi</summary>

```
pixi search openscad --channel realthunder
```

</details>

<details>
<summary>With mamba repoquery, which may provide more information</summary>

```
# Search all versions available on your platform:
mamba repoquery search openscad --channel realthunder

# List packages depending on `openscad`:
mamba repoquery whoneeds openscad --channel realthunder

# List dependencies of `openscad`:
mamba repoquery depends openscad --channel realthunder
```

</details>




Updating openscad-feedstock
===========================

If you would like to improve the openscad recipe or build a new
package version, please fork this repository and submit a PR. Upon submission,
your changes will be run on the appropriate platforms to give the reviewer an
opportunity to confirm that the changes result in a successful build. Once
merged, the recipe will be re-built and uploaded automatically to the
`realthunder` channel, whereupon the built conda packages will be available for
everybody to install and use from the `realthunder` channel.
Note that all branches in the Thundereal/openscad-feedstock are
immediately built and any created packages are uploaded, so PRs should be based
on branches in forks, and branches in the main repository should only be used to
build distinct package versions.

In order to produce a uniquely identifiable distribution:
 * If the version of a package **is not** being increased, please add or increase
   the [``build/number``](https://docs.conda.io/projects/conda-build/en/latest/resources/define-metadata.html#build-number-and-string).
 * If the version of a package **is** being increased, please remember to return
   the [``build/number``](https://docs.conda.io/projects/conda-build/en/latest/resources/define-metadata.html#build-number-and-string)
   back to 0.

Feedstock Maintainers
=====================

* [@realthunder](https://github.com/realthunder/)

