# Copyright 2023-2024 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Metapackage for Fpemud OS session vnc-vnc-workstation"

LICENSE="metapackage"
SLOT="0"
IUSE=""
KEYWORDS="amd64 arm arm64 hppa ia64 loong ppc ppc64 riscv sparc x86"

RDEPEND="
	gui-apps/wayvnc
	app-i18n/fcitx[-autostart]
	app-i18n/fcitx-gtk
	app-i18n/fcitx-qt
"
