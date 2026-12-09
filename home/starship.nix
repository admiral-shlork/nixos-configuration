{ config, lib, pkgs, ... }:

{
  programs.bash.enable = true;
  # visit: https://gist.github.com/s-a-c/0e44dc7766922308924812d4c019b109
  # for Starship configuration in Nix
  programs.starship.enable = true;
  programs.starship.settings = {
    add_newline = true;
    format = "[░▒▓](#1f6f78)$time[](bg:#c9a44a fg:#1f6f78)$os$shlvl$shell$username[@](fg:#11111b bg:#c9a44a)$hostname[:](fg:#11111b bg:#c9a44a)[$battery](fg:#11111b bg:#c9a44a)$jobs[](bg:#2a5f8f fg:#c9a44a)$directory[](bg:#2a9d8f fg:#2a5f8f)$container$docker_context$nix_shell[](bg:#35577a fg:#2a9d8f)$git_branch$git_commit$git_metrics$git_state$git_status[](bg:#d98a4a fg:#35577a)$nodejs$bun$rust$golang$php[](bg:#a05f28 fg:#d98a4a)$cmd_duration[](fg:#a05f28)\n$character";
    shlvl = {
      disabled = false;
      symbol = "ﰬ";
      format = "[$symbol$shlvl ]($style)";
      style = "bold fg:#11111b bg:#c9a44a";
    };
    shell = {
      disabled = false;
      format = "";
      bash_indicator = "(bright-white) ";
    };
    time = {
      disabled = false;
      format = "[[ $time](fg:#f8fafc bg:#1f6f78)]($style)";
      style = "bg:#1f6f78";
      time_format = "%T";
      utc_time_offset = "local";
    };
    os = {
      disabled = false;
      style = "bg:#c9a44a fg:#11111b";
      format = "[ $symbol ]($style)";
      symbols = {
        Windows = "󰍲";
        Ubuntu = "󰕈";
        SUSE = "";
        Raspbian = "󰐿";
        Mint = "󰣭";
        Macos = "󰀵";
        Manjaro = "";
        Linux = "󰌽";
        Gentoo = "󰣨";
        Fedora = "󰣛";
        Alpine = "";
        Amazon = "";
        Android = "";
        AOSC = "";
        Arch = "󰣇";
        Artix = "󰣇";
        EndeavourOS = "";
        CentOS = "";
        Debian = "󰣚";
        Redhat = "󱄛";
        RedHatEnterprise = "󱄛";
        Pop = "";
        NixOS = "";
      };
    };
    directory = {
      disabled = false;
      style = "fg:#f8fafc bg:#2a5f8f";
      format = "[ $path]($style)[$read_only]($read_only_style)";
      truncation_length = 0;
      truncation_symbol = "…/";
      truncate_to_repo = false;
      read_only = " 🔒";
      read_only_style = "bold fg:#f8fafc bg:#b84a32";
      use_logical_path = true;
      use_os_path_sep = true;
      substitutions = {
        Documents = "󰈙 ";
        Downloads = " ";
        Music = " ";
        Pictures = " ";
      };
    };
    battery = {
      format = "[ $symbol$percentage]($style)";
      charging_symbol = " ";
      discharging_symbol = " ";
      empty_symbol = " ";
      full_symbol = " ";
      unknown_symbol = " ";
      disabled = false;
      display = [
        {
          style = "bold fg:#f8fafc bg:#b84a32";
          threshold = 10;
        }
      ];
    };
    character = {
      format = "$symbol";
      vicmd_symbol = "[❮](bold green)";
      disabled = false;
      success_symbol = "[➜](bold green) ";
      error_symbol = "[✗](bold red) ";
    };
    cmd_duration = {
      min_time = 2000;
      format = "[[ ⏱ $duration](fg:#f8fafc bg:#a05f28)]($style)";
      style = "bg:#a05f28";
      show_milliseconds = false;
      disabled = false;
      show_notifications = false;
      min_time_to_notify = 45000;
    };
    container = {
      format = "[ $symbol$name]($style)";
      symbol = "⬢";
      style = "bold fg:#11111b bg:#2a9d8f";
      disabled = false;
    };
    docker_context = {
      format = "[ $symbol$context]($style)";
      style = "bold fg:#11111b bg:#2a9d8f";
      symbol = "";
      only_with_files = true;
      disabled = false;
      detect_extensions = [];
      detect_files = [
        "docker-compose.yml"
        "docker-compose.yaml"
        "Dockerfile"
      ];
      detect_folders = [];
    };
    nix_shell = {
      format = "[ $symbol$state]($style)";
      symbol = "";
      style = "bold fg:#11111b bg:#2a9d8f";
      disabled = false;
    };
    username = {
      format = "[$user]($style)";
      show_always = true;
      style_root = "bold fg:#f8fafc bg:#b84a32";
      style_user = "bold fg:#11111b bg:#c9a44a";
      disabled = false;
    };
    hostname = {
      disabled = false;
      format = "[$ssh_symbol$hostname]($style)";
      ssh_only = false;
      style = "bold fg:#11111b bg:#c9a44a";
      trim_at = ".";
    };
    jobs = {
      threshold = 1;
      symbol_threshold = 0;
      number_threshold = 2;
      format = "[ $symbol$number]($style)";
      symbol = "✦";
      style = "bold fg:#11111b bg:#c9a44a";
      disabled = false;
    };
    git_branch = {
      format = "[[ $symbol](fg:#73daca bg:#35577a)[ $branch](fg:#f8fafc bg:#35577a)]($style)";
      symbol = "";
      style = "bg:#35577a";
      only_attached = false;
      disabled = false;
    };
    git_commit = {
      commit_hash_length = 7;
      format = "[[ $hash$tag](fg:#f8fafc bg:#35577a)]($style)";
      style = "bg:#35577a";
      only_detached = true;
      disabled = false;
      tag_symbol = " 🏷  ";
      tag_disabled = true;
    };
    git_metrics = {
      added_style = "bold fg:#a3d977 bg:#35577a";
      deleted_style = "bold fg:#ffc2cd bg:#35577a";
      only_nonzero_diffs = true;
      format = "([ +$added]($added_style))([ -$deleted]($deleted_style))";
      disabled = false;
    };
    git_state = {
      am = "AM";
      am_or_rebase = "AM/REBASE";
      bisect = "BISECTING";
      cherry_pick = "🍒PICKING";
      disabled = false;
      format = "([ $state( $progress_current/$progress_total)]($style))";
      merge = "MERGING";
      rebase = "REBASING";
      revert = "REVERTING";
      style = "bold fg:#f5d9a0 bg:#35577a";
    };
    git_status = {
      ahead = "🏎💨$count";
      behind = "😰$count";
      conflicted = "🏳";
      deleted = "🗑";
      disabled = false;
      diverged = "😵";
      format = "[[ ($all_status$ahead_behind)](fg:#f8fafc bg:#35577a)]($style)";
      ignore_submodules = false;
      modified = "📝";
      renamed = "👅";
      staged = "[++($count)](fg:#a3d977)";
      stashed = "📦";
      style = "bg:#35577a";
      untracked = "🤷";
      up_to_date = "✓";
    };
    nodejs = {
      symbol = "";
      style = "bg:#d98a4a";
      format = "[[ $symbol ($version)](fg:#11111b bg:#d98a4a)]($style)";
    };
    bun = {
      symbol = "";
      style = "bg:#d98a4a";
      format = "[[ $symbol ($version)](fg:#11111b bg:#d98a4a)]($style)";
    };
    rust = {
      symbol = "";
      style = "bg:#d98a4a";
      format = "[[ $symbol ($version)](fg:#11111b bg:#d98a4a)]($style)";
    };
    golang = {
      symbol = "";
      style = "bg:#d98a4a";
      format = "[[ $symbol ($version)](fg:#11111b bg:#d98a4a)]($style)";
    };
    php = {
      symbol = "";
      style = "bg:#d98a4a";
      format = "[[ $symbol ($version)](fg:#11111b bg:#d98a4a)]($style)";
    };
    sudo = {
      format = "[as $symbol]($style)";
      symbol = "🧙 ";
      style = "bold fg:#f8fafc bg:#b84a32";
      allow_windows = false;
      disabled = true;
    };
  };
}
