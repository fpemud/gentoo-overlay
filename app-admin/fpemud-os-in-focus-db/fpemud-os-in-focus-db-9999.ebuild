# Copyright 1999-2012 Gentoo Foundation
# Distributed under the terms of the GNU General Public License v2
# $Header: $

EAPI=8

inherit git-r3

DESCRIPTION="in-focus database for Fpemud OS"
SRC_URI=""
EGIT_REPO_URI="https://gitee.com/fpemud/in-focus-db"

KEYWORDS="amd64"
LICENSE="GPL-3"
SLOT="0"
IUSE=""

# don't install README doc
DOCS=()
HTML_DOCS=()
