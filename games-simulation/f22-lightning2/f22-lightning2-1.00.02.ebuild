# Copyright 1999-2012 Gentoo Foundation
# Distributed under the terms of the GNU General Public License v2
# $Header: $

EAPI=8
inherit desktop

DESCRIPTION="F-22 Lightning 2"
HOMEPAGE=""
SRC_URI="http://fpemud-distfiles.local/httpdir/F-22.Lightning.2.zip"
LICENSE="unknown"
SLOT="0"
KEYWORDS="-* amd64 x86"
IUSE=""
RESTRICT="mirror"

DEPEND="app-arch/unzip"
RDEPEND="games-emulation/dosbox-staging"

src_unpack() {
	unzip "${DISTDIR}/F-22.Lightning.2.zip" -d "${WORKDIR}/gamedir"
	cp "${FILESDIR}/${PN}-dosbox.conf" "${WORKDIR}/gamedir/dosbox.conf"
	patch "${WORKDIR}/gamedir/SETUP.CFG" "${FILESDIR}/${PN}-setup.cfg-dosbox.patch"
}

src_prepare() {
	eapply_user

	# Prepare the wrapper script
	sed -e "s/^GAMEDIR=.*$/GAMEDIR=\/opt\/${PN}/g" \
	    -e "s/^DATADIR=.*$/DATADIR=~\/.cache\/${PN}/g" "${FILESDIR}/${PN}" > "${WORKDIR}/${PN}"
}

src_install() {
	dodir "opt/${PN}"
	cp -r gamedir/* "${D}/opt/${PN}"

	dobin "${PN}"
	domenu "${FILESDIR}/${PN}.desktop"
}

pkg_extra_files() {
	echo "~/.cache/f22-lightning2/***"
}
