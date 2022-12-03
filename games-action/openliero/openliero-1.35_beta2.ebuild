# Copyright 1999-2012 Gentoo Foundation
# Distributed under the terms of the GNU General Public License v2
# $Header: $

EAPI=8
inherit desktop

DESCRIPTION="Almost exact clone of Liero"
HOMEPAGE="http://open.liero.be/"
SRC_URI="http://fpemud-distfiles.local/httpdir/liero-1.35b2-bundle.zip"
LICENSE="BSD"
SLOT="0"
KEYWORDS="-* amd64 x86"
IUSE=""
RESTRICT="mirror"

RDEPEND="media-libs/libsdl
         media-libs/sdl-mixer"
DEPEND="${RDEPEND}"

S=${WORKDIR}

src_unpack() {
	unzip "${DISTDIR}/liero-1.35b2-bundle.zip" -d "${WORKDIR}"

	# Restruct the directory.
	mv -vf "${WORKDIR}/liero-1.35b2-bundle" "${WORKDIR}/liero"

	mkdir -v "${WORKDIR}/default-config"
	mv -vf "${WORKDIR}/liero/LIERO.DAT" "${WORKDIR}/default-config"

	cp -vf "${DISTDIR}/${PN}.bin" "${WORKDIR}/liero/openliero"
	chmod -v 0755 "${WORKDIR}/liero/openliero"
}

src_prepare() {
	eapply_user

        # Prepare the wrapper script
        sed -e "s/^GAMEDIR=.*$/GAMEDIR=\/opt\/${PN}/g" \
            -e "s/^DATADIR=.*$/DATADIR=~\/.cache\/${PN}/g" "${FILESDIR}/${PN}" > "${WORKDIR}/${PN}"
}

src_install() {
	dodir "opt/${PN}"
	cp -r "default-config" "${D}/opt/${PN}"
	cp -r "liero" "${D}/opt/${PN}"

	dobin "${PN}"
#       doicon "${FILESDIR}/${PN}.png"
        domenu "${FILESDIR}/${PN}.desktop"
}

pkg_extra_files() {
	echo "~/.local/share/openliero/***"
}
