# Copyright 1999-2012 Gentoo Foundation
# Distributed under the terms of the GNU General Public License v2
# $Header: $

EAPI=8

DESCRIPTION="the Inno Setup Unpacker"
HOMEPAGE="https://innounp.sourceforge.net"
SRC_URI="https://github.com/WhatTheBlock/${PN}/releases/download/v${PV}/${PN}.exe"
LICENSE="GPL"
SLOT="0"
KEYWORDS="-* amd64 x86"
IUSE=""
RESTRICT="mirror"

DEPEND=""
RDEPEND="virtual/wine[abi_x86_32]"

S=${WORKDIR}

src_prepare() {
	eapply_user

	# Prepare the wrapper script
	sed -e "s/^OPTDIR=.*$/OPTDIR=\/opt\/${PN}/g" \
	    -e "s/^DATADIR=.*$/DATADIR=~\/.cache\/${PN}/g" "${FILESDIR}/${PN}" > "${WORKDIR}/${PN}"
}

src_install() {
	dobin "${PN}"
	rm -f "${PN}"

	dodir "opt/${PN}"
	cp ${DISTDIR}/${PN}.exe "${D}/opt/${PN}"
}
