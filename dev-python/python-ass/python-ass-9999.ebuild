# Copyright 1999-2012 Gentoo Foundation
# Distributed under the terms of the GNU General Public License v2
# $Header: $

EAPI=8
PYTHON_COMPAT=( python3_{6..13} )
DISTUTILS_USE_PEP517=setuptools

inherit distutils-r1 git-r3

DESCRIPTION="A library for parsing and manipulating Advanced SubStation Alpha subtitle files."
HOMEPAGE="https://github.com/rfw/python-ass"
EGIT_REPO_URI="mirror://github/rfw/python-ass.git"

LICENSE="unknown"
KEYWORDS="~amd64 ~x86"
SLOT="0"
IUSE=""
RDEPEND=""
DEPEND=""
