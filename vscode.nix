{ config, pkgs, lib, ... }: {
    options = {
        vscodium.extensions = lib.mkOption { default = []; };
        vscodium.user = lib.mkOption { };     # <- Must be supplied
        vscodium.homeDir = lib.mkOption { };  # <- Must be supplied
        nixpkgs.latestPackages = lib.mkOption { default = []; };
    };

    config = {

        environment.systemPackages = [ pkgs.vscodium ];

        system.activationScripts.fix-vscode-extensions = {
            text = ''
                EXT_DIR=${config.vscodium.homeDir}/.vscode-oss/extensions
                mkdir -p $EXT_DIR
                chown ${config.vscodium.user}:users $EXT_DIR
                for x in ${lib.concatMapStringsSep " " toString config.vscodium.extensions}; do
                    ln -sf $x/share/vscode/extensions/* $EXT_DIR/
                done
                chown -R ${config.vscodium.user}:users $EXT_DIR
            '';
            deps = [];
        };
    };
}