# Copyright 2023-2024 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Metapackage for Fpemud OS session physical-gui-workstation"

LICENSE="metapackage"
SLOT="0"
IUSE=""
KEYWORDS="amd64 arm arm64 hppa ia64 loong ppc ppc64 riscv sparc x86"

RDEPEND="
	gui-libs/greetd
	media-video/pipewire
	media-video/wireplumber
        media-plugins/gst-plugins-pulse
	gui-wm/wayfire
	gui-apps/wf-shell
	app-i18n/fcitx[-autostart]
	app-i18n/fcitx-gtk
	app-i18n/fcitx-qt
	app-i18n/fcitx-chinese-addons
	app-misc/brightnessctl
	gui-apps/wl-clipboard
	gui-apps/grim
	gui-apps/slurp
        media-video/uxplay"
