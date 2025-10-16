# ===============================================================
# Dockerfile to compile XeLaTeX with full Hebrew support
# Compatible with Mac ARM (M1/M2/M3) and Intel
# ===============================================================

# Modern TeX Live image, multi-arch (supports arm64 and amd64)
FROM texlive/texlive:latest

# Install necessary dependencies (fontconfig, etc.)
RUN apt-get update && apt-get install -y \
    fontconfig \
    fonts-freefont-ttf \
    && apt-get clean && rm -rf /var/lib/apt/lists/*

# Add Ezra SIL fonts
WORKDIR /usr/share/fonts/truetype
COPY SILEOT.ttf .
COPY SILEOTSR.ttf .

# Refresh font cache
RUN fc-cache -fv

# Verify that the fonts are correctly recognized
RUN fc-list | grep -i "Ezra" || echo "⚠️ Ezra font not found"

# Working directory
WORKDIR /workdir

# Default command (can be overridden with docker run)
CMD ["xelatex", "main.tex"]