EAPI=8

inherit cmake toolchain-funcs git-r3

DESCRIPTION="xdg-desktop-portal backend for Hyprland"
HOMEPAGE="https://github.com/hyprwm/xdg-desktop-portal-hyprland"
EGIT_REPO_URI="https://github.com/hyprwm/xdg-desktop-portal-hyprland.git"

SLOT="0"
IUSE="elogind systemd -test"
REQUIRED_USE="?? ( elogind systemd )"
RESTRICT="!test? ( test )"

DEPEND="
        >=dev-cpp/sdbus-c++-2.0.0
        dev-libs/hyprlang:=
        dev-libs/wayland
        gui-libs/hyprutils:=
        gui-libs/hyprtoolkit
        media-libs/mesa
        media-video/pipewire:=
        sys-apps/util-linux
        x11-libs/libdrm
        || (
                sys-libs/basu
                elogind? ( >=sys-auth/elogind-237 )
                systemd? ( >=sys-apps/systemd-237 )
        )
"

RDEPEND="
        ${DEPEND}
        sys-apps/xdg-desktop-portal
"

BDEPEND="
        >=dev-libs/hyprland-protocols-0.8.0
        >=dev-libs/wayland-protocols-1.39
        >=dev-util/hyprwayland-scanner-0.4.2
        virtual/pkgconfig
        || ( >=sys-devel/gcc-16:* >=llvm-core/clang-19:* )
"

src_prepare() {
        sed -i "/add_compile_options(-O3)/d" "${S}/CMakeLists.txt" || die
        cmake_src_prepare
}


src_configure() {
    local mycmakeargs=(
        -DBUILD_TESTING=$(usex test)
    )

    cmake_src_configure
}
