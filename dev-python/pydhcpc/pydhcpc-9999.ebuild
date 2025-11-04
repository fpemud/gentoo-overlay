# Copyright 1999-2013 Gentoo Foundation
# Distributed under the terms of the GNU General Public License v2
# $Header: $

EAPI=8
PYTHON_COMPAT=( python3_{7..14} )
DISTUTILS_USE_PEP517=setuptools

inherit distutils-r1 git-r3

DESCRIPTION="Python DHCP client library based on pyroute2"
HOMEPAGE=""
EGIT_REPO_URI="mirror://github/fpemud/pydhcpc.git"

LICENSE="GPLv3"
SLOT="0"
KEYWORDS="~amd64 ~ppc ~x86 ~amd64-linux ~x86-linux"
IUSE=""

DEPEND="dev-python/setuptools[${PYTHON_USEDEP}]
        dev-python/pyroute2[${PYTHON_USEDEP}]
        dev-python/linuxfd[${PYTHON_USEDEP}]"
RDEPEND=""
