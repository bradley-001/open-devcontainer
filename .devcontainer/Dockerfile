# syntax=docker/dockerfile:1

FROM docker.io/archlinux:latest

# Add CORE: vim, nano, wget, curl, fzf, ripgrep, nslookup, dig, build-essentials, cmake, git
# `bind` provides nslookup and dig. Node from nvm needs libatomic. pacman -Scc cannot run unattended, hence the rm.
RUN pacman -Syu --noconfirm --needed \
      vim nano wget curl fzf ripgrep bind git openssh openssl gnupg less which zip unzip man-db \
      base-devel cmake ninja clang libatomic \
      zsh zsh-completions zsh-autosuggestions zsh-syntax-highlighting \
      rustup go nvm uv bun \
 && rm -rf /var/cache/pacman/pkg/*

# Files baked into /etc, each in its final path under rootfs/:
#  - git defaults at system scope, so a host .gitconfig copied into the container takes precedence
#  - the zshrc template, copied to new users from /etc/skel
COPY --chmod=u=rwX,go=rX rootfs/ /

RUN useradd --create-home --uid 1000 --shell /bin/zsh vscode \
 && echo 'vscode ALL=(ALL) NOPASSWD: ALL' > /etc/sudoers.d/vscode \
 && chmod 440 /etc/sudoers.d/vscode

# Add Developer Experience: ZSH with auto complete, syntax highlighting, syntax autocomplete/fzf, git integration
# fzf-tab is not in the Arch repositories. oh-my-zsh is pinned to a commit and loses .git so it never updates.
RUN git clone -q --depth 1 --branch v1.3.0 https://github.com/Aloxaf/fzf-tab /usr/share/zsh/plugins/fzf-tab \
 && rm -rf /usr/share/zsh/plugins/fzf-tab/.git \
 && git init -q /usr/share/oh-my-zsh \
 && git -C /usr/share/oh-my-zsh fetch -q --depth 1 https://github.com/ohmyzsh/ohmyzsh ed33bfec5bad16c62298af5b2a45a18c41eff314 \
 && git -C /usr/share/oh-my-zsh checkout -q FETCH_HEAD \
 && rm -rf /usr/share/oh-my-zsh/.git

ENV LANG=C.UTF-8

# Configure git defaults. Rebasing over merging. If possible allow access to GPG and SSH keys on host. GPG signing by default.
# See rootfs/etc/gitconfig. VS Code forwards the host SSH and GPG agents; no key material enters the image.

# Add Key Libraries: Rust, Go, NVM with default at newest LTS, uv for python with the latest LTS installed and set as the default, bun, sdkman for Java LTS, latest C++ and C build tools
# Go, bun and the C/C++ toolchain come from pacman above. Each step removes its download cache.
USER vscode
WORKDIR /home/vscode

ENV NVM_DIR=/home/vscode/.nvm \
    NVM_SYMLINK_CURRENT=true \
    SDKMAN_DIR=/home/vscode/.sdkman \
    VP_HOME=/home/vscode/.vite-plus \
    JAVA_HOME=/home/vscode/.sdkman/candidates/java/current
ENV PATH=/home/vscode/.local/bin:$NVM_DIR/current/bin:$JAVA_HOME/bin:/home/vscode/.cargo/bin:/home/vscode/go/bin:/home/vscode/.bun/bin:$VP_HOME/bin:/usr/lib/rustup/bin:$PATH

# The minimal profile leaves out rust-docs, about 700 MB. Arch keeps the rust-analyzer proxy off the default PATH, hence /usr/lib/rustup/bin.
RUN rustup set profile minimal \
 && rustup default stable \
 && rustup component add clippy rustfmt rust-analyzer

RUN bash -c 'source /usr/share/nvm/nvm.sh && nvm install --lts && nvm alias default "lts/*" && nvm use default && nvm cache clear'

# Vite+ (`vp`). nvm stays in charge of Node, so its own Node manager is off.
RUN curl -fsSL https://vite.plus | VP_NODE_MANAGER=no bash

# Python has no LTS releases; this takes the newest stable.
RUN uv python install --default

# sdkman installs the newest Java LTS by default.
RUN curl -fsSL "https://get.sdkman.io?rcupdate=false" | bash \
 && sed -i 's/sdkman_auto_answer=false/sdkman_auto_answer=true/' "$SDKMAN_DIR/etc/config" \
 && bash -c 'source "$SDKMAN_DIR/bin/sdkman-init.sh" && sdk install java' \
 && rm -rf "$SDKMAN_DIR/tmp"/*
