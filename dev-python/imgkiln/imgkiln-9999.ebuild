# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{10..14} )
inherit distutils-r1 git-r3

DESCRIPTION="Composable Python stages for building Gentoo disk images"
HOMEPAGE="https://github.com/vonabarak/imgkiln"
EGIT_REPO_URI="https://github.com/vonabarak/imgkiln.git"
EGIT_BRANCH="main"

LICENSE="BSD"
SLOT="0"

EPYTEST_PLUGINS=()
# Formatting tools are checked by upstream CI.
EPYTEST_IGNORE=(
	tests/test_python_style.py
)

distutils_enable_tests pytest
