# Copyright 1999-2012 Gentoo Foundation
# Distributed under the terms of the GNU General Public License v2
# $Header: $

EAPI=7

inherit desktop

DESCRIPTION="Portal"
HOMEPAGE="http://www.valvesoftware.com/games/portal.html"
SRC_URI="http://fpemud-distfiles.local/httpdir/Portal.tar.gz"

LICENSE="unknown"
SLOT="0"
KEYWORDS="-* ~amd64 ~x86"

IUSE=""
RESTRICT="strip mirror"

DEPEND=""
RDEPEND="dev-libs/nss[abi_x86_32]
         dev-libs/nspr[abi_x86_32]
         dev-libs/libgcrypt-compat:11[abi_x86_32]
         media-libs/libpng-compat:1.2[abi_x86_32]
         media-libs/alsa-lib[abi_x86_32]
         media-libs/libsdl2[abi_x86_32]
         x11-libs/cairo[abi_x86_32]
         x11-libs/gtk+:2[abi_x86_32]
         net-print/cups[abi_x86_32]"

S="${WORKDIR}"

src_unpack() {
	return
}

src_prepare() {
	eapply_user

	# Prepare the wrapper script
	sed -e "s/^GAMEDIR=.*$/GAMEDIR=\/opt\/Portal/g" \
	    -e "s/^DATADIR=.*$/DATADIR=~\/.cache\/Portal/g" "${FILESDIR}/${PN}" > "${WORKDIR}/${PN}"
}

src_install() {
	local dir="opt/Portal"

	dodir "opt"
	tar -xzf "${DISTDIR}/Portal.tar.gz" -C "${D}/opt"
	find "${D}/opt/Portal" -name *.cache -print0 | xargs -0 rm

	dobin "${PN}"
	newicon "${D}/opt/Portal/portal/resource/game.ico" "${PN}.ico"
	make_desktop_entry "${PN}" "Portal" "${PN}"
}

pkg_extra_files() {
	echo "~/.local/share/Portal/***"
}
