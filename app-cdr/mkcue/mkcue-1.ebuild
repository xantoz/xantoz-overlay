# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2
# $Header: $

EAPI="5"

DESCRIPTION="mkcue generates cue sheets from a CD's TOC"
HOMEPAGE="http://httpredir.debian.org/debian/pool/main/m/mkcue/mkcue_1.orig.tar.gz"
SRC_URI="http://httpredir.debian.org/debian/pool/main/m/mkcue/mkcue_1.orig.tar.gz"
S="${WORKDIR}/mkcue-1.orig"

LICENSE="GPL-2"
SLOT="0"
KEYWORDS="~amd64"
IUSE=""

RESTRICT="mirror"

DEPEND=""
RDEPEND="${DEPEND}"

src_install() {
	# make install does not work because target directory does not exist
	dobin mkcue
	dodoc README
}

src_configure() {
	CXXFLAGS="${CXXFLAGS} -std=c++11" econf
}
