{ config, pkgs, pkgs-unstable, inputs, ... }:

{
	# packages (stable)
	home.packages = (with pkgs; [
		hyprpolkitagent
		hyprlock
		hyprpaper
		swaynotificationcenter

		hyprpicker
		hyprshot
		wl-clipboard
		gdu
		wiremix
		libnotify # provides notify-send
		localsend
		syncplay
		android-tools

		tree
		yt-dlp
		ffmpeg
		imagemagick

		fortune
		cowsay
		cmatrix
		tt
		
		nautilus
			ffmpegthumbnailer
			papers
		
		# display icons correctly in browser filepicker
		whitesur-icon-theme

		zathura
		typst

		ungoogled-chromium
		signal-desktop
		deezer-desktop
		filen-desktop
		discord
		anki

		proton-vpn
		qbittorrent
		# keepassxc

	# packages (unstable)
  	]) ++ (with pkgs-unstable; [
		# some unstable packages
		ente-desktop
		proton-pass
	]);

	imports = [
		# importing some extra/unstable modules options
		# inputs.home-manager-unstable.modules.programs.something.nix
		# inputs.areofyl-fetch.homeManagerModules.default
	];

	# enable autostarts 
	xdg.autostart.enable = true;

	# nix helper (nh)
	programs.nh = {
		enable = true;
		clean.enable = true;
		clean.extraArgs = "--keep-since 7d --keep 10";
		flake = "${config.home.homeDirectory}/nishi-nixos-config"; # sets NH_OS_FLAKE variable
	};

	# fetch
	# programs.fetch = {
	# 	enable = true;
	# 	labelColor = "blue";
	# 	separator = "─";
	# 	info = [
	# 		"os"
	# 		"kernel"
	# 		"packages"
	# 		"shell"
	# 		"wm"
	# 		"host"
	# 		"cpu"
	# 		"gpu"
	# 		"memory"
	# 		"disk"
	# 		"terminal"
	# 		"colors"
	# 	];
	# 	size = 1.0;
	# 	speed = 1.0;
    	# 	spin = "y";
	# };

	# obsidian
	home.file."Vault/jinsei-obsidian/.obsidian/themes/OLED.Black" = {
		source = inputs.self + "/dotfiles/obsidian" ;
		recursive = true;
	};
	programs.obsidian = {
		enable = true;
		vaults."jinsei-obsidian" = {
			target = "${config.home.homeDirectory}/Vault/jinsei-obsidian";
			settings.appearance = {
				accentColor = "#e3e3e3";
				textFontFamily = "";
				cssTheme = "OLED.Black";
			};
		};
	};
		
	# mpv
	xdg.configFile."mpv/scripts".source = inputs.self + "/dotfiles/mpv";
	programs.mpv = {
		enable = true;
		# scripts = [ pkgs.mpvScripts.mpvacious ];
		config = {
			save-position-on-quit = true;
			profile = "gpu-hq";
			hwdec = "auto-safe";
		};
	};
	
	# keepassxc
	# programs.keepassxc = {
	# 	enable = true;
	# 	autostart = true;
	# 	# all options:
	# 	# https://github.com/keepassxreboot/keepassxc/blob/develop/src/core/Config.cpp
	# 	settings = {
	# 		Browser.Enabled = true;
	# 		GUI = {
	# 			MinimizeOnClose = true;
	# 			MinimizeToTray = true;
	# 			MinimizeOnStartup = true;
	# 			ShowTrayIcon = true;
	# 			ApplicationTheme = "dark";
	# 		};
	# 		Security = {
	# 			ClearClipboardTimeout = 30;
	# 			LockDatabaseIdleSeconds = 1800;
	# 		};
	# 	};
	# };
}
