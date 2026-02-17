image := "dangerous-claude"

install:
    docker build -t {{image}} .
    ln -sf "$(pwd)/bin/danger" $HOME/.local/bin/danger
    @echo "Installed. Run 'danger' from any directory."

uninstall:
    rm -i $HOME/.local/bin/danger
