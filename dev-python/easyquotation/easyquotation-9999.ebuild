# Copyright 1999-2013 Gentoo Foundation
# Distributed under the terms of the GNU General Public License v2
# $Header: $

EAPI=8
PYTHON_COMPAT=( python3_{7..14} )
DISTUTILS_USE_PEP517=setuptools

inherit distutils-r1 git-r3

DESCRIPTION=""
HOMEPAGE="https://github.com/shidenggui/easyquotation"
EGIT_REPO_URI="mirror://github/shidenggui/easyquotation"

LICENSE="unknown"
SLOT="0"
KEYWORDS="~amd64 ~ppc ~x86 ~amd64-linux ~x86-linux"
IUSE=""

DEPEND="dev-python/setuptools[${PYTHON_USEDEP}]
        dev-python/aiohttp
        dev-python/requests
        dev-python/easyutils"
RDEPEND=""
