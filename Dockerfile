# Arch Linux as base, because CachyOS is Arch-based
# = same packages, same versions
FROM archlinux:latest

# Install packages in a single RUN layer (fewer image layers = smaller)
RUN pacman -Syu --noconfirm && \
    pacman -S --noconfirm \
    # Qt6 QML Runtime (qml command for previewing)
    qt6-declarative \
    qt6-base \
    qt6-tools \
    # OpenGL for rendering (required by QML for animations)
    mesa \
    libglvnd \
    # Fonts so text doesn't appear empty
    ttf-dejavu \
    ttf-liberation && \
    # Clear cache, keeps the image small
    pacman -Sc --noconfirm

WORKDIR /widgets

# Default command: interactive shell
CMD ["bash"]