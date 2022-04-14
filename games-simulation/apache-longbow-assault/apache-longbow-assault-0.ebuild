# Copyright 1999-2012 Gentoo Foundation
# Distributed under the terms of the GNU General Public License v2
# $Header: $

EAPI=7
inherit eutils

DESCRIPTION="Apache Longbow Assault"
HOMEPAGE=""
SRC_URI="http://fpemud-distfiles.local/pub/${PN}.zip"
LICENSE="unknown"
SLOT="0"
KEYWORDS="-* amd64 x86"
IUSE=""
RESTRICT="mirror"

DEPEND="app-arch/unzip"
RDEPEND="virtual/wine[abi_x86_32]"

S="${WORKDIR}"

src_unpack() {
	return
}

src_prepare() {
	eapply_user
}

src_install() {
	unzip -q "${DISTDIR}/${PN}.zip" -d "${D}"

	# FIXME
	if [ -e "Longbow/Longbow.exe" ] ; then
		cp -f "Apache Air Longbow/Longbow.exe" "${D}/opt/${PN}/Longbow"
	fi

	dobin "${FILESDIR}/${PN}"
#	doicon "${FILESDIR}/${PN}.png"
	domenu "${FILESDIR}/${PN}.desktop"
}

pkg_extra_files() {
	echo ".config/apache-longbow-assault/***"
	echo ".local/share/apache-longbow-assault/***"
}
