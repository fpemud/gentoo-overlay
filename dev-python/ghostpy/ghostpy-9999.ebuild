# Copyright 1999-2013 Gentoo Foundation
# Distributed under the terms of the GNU General Public License v2
# $Header: $

EAPI=8
PYTHON_COMPAT=( python3_{7..14} )
DISTUTILS_USE_PEP517=setuptools

inherit distutils-r1 git-r3

DESCRIPTION="Webkit based scriptable web browser for python."
HOMEPAGE="http://ghost-py.readthedocs.org"
EGIT_REPO_URI="mirror://github/jeanphix/Ghost.py"

LICENSE="GPLv3"
SLOT="0"
KEYWORDS="~amd64 ~ppc ~x86 ~amd64-linux ~x86-linux"
IUSE=""

DEPEND="dev-python/setuptools[${PYTHON_USEDEP}]"
RDEPEND="|| ( dev-python/PyQt4[X,webkit] dev-python/pyside[X,webkit] )"

src_prepare() {
	rm -rf tests
}
