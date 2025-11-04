# Copyright 1999-2012 Gentoo Foundation
# Distributed under the terms of the GNU General Public License v2
# $Header: $

EAPI=8
PYTHON_COMPAT=( python3_{7..14} )
DISTUTILS_USE_PEP517=setuptools

inherit distutils-r1 git-r3

DESCRIPTION="Works with Linux namespaces through glibc with pure python."
HOMEPAGE="https://github.com/Friz-zy/pyspaces"
EGIT_REPO_URI="mirror://github/Friz-zy/pyspaces.git"

LICENSE="MIT"
KEYWORDS="~amd64 ~ppc ~x86 ~amd64-linux ~x86-linux"
SLOT="0"
IUSE=""

DEPEND="dev-python/setuptools[${PYTHON_USEDEP}]
        app-text/pandoc"
RDEPEND=""

