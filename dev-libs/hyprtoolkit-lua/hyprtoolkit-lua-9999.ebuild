EAPI=8
inherit cmake git-r3

DESCRIPTION="Official implementation library for the hypr config language"
HOMEPAGE="https://github.com/hyprwm/hyprlang"
EGIT_REPO_URI="https://github.com/hyprwm/hyprtoolkit-lua.git"

SLOT="0"

RDEPEND="
        gui-libs/hyprtoolkit
"
DEPEND="${RDEPEND}"

src_configure() {
        local mycmakeargs=(
                -DBUILD_TESTING=OFF
        )

        cmake_src_configure
}
