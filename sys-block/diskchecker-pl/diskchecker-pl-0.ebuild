# Copyright 1999-2012 Gentoo Foundation
# Distributed under the terms of the GNU General Public License v2
# $Header: $

EAPI=8

DESCRIPTION="Brad's el-ghetto do-our-storage-stacks-lie?-script"
LICENSE="unknown"
SLOT="0"
KEYWORDS="*"
IUSE=""

DEPEND=""
RDEPEND=""

S=${WORKDIR}

src_install() {
	dobin "${FILESDIR}/diskchecker.pl"
}
