# Screen Recording Auto-Compress

Monitor `~/Desktop`, auto-compress `.mov`/`.mp4` screen recordings via ffmpeg, delete original.

## Prerequisites

```bash
brew install ffmpeg
```

## Structure

```
auto_compress/
├── bin/                          # Script
│   └── compress_screen_recording.sh
├── launchd/                      # LaunchAgent template
│   └── com.user.compress-screen-recording.plist
├── logs/                         # Runtime logs
│   ├── stdout.log
│   └── stderr.log
├── install.sh                    # Install / uninstall
└── README.md
```

## Install

```bash
./install.sh install
```

## Uninstall

```bash
./install.sh uninstall
```

## How it works

- 5s poll via `stat` — zero CPU when dir unchanged
- Skips in-use files (`lsof`) and existing `_compressed.mp4`
- h264 `crf 28` `preset fast` → 50-80% smaller
- LaunchAgent runs on login
- All files self-contained in project dir

## Customize watch directory

```bash
# Temporary:
WATCH_DIR=~/Desktop ./install.sh install

# Permanent: edit DIR= in bin/compress_screen_recording.sh
```
