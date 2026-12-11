# Repository Guidelines

## Project Structure

The source project is checked out in `../radio_spotify_lego/`. Its `web/` directory is published through GitHub Pages. [GitHub repository](https://github.com/mathemagie/radio_spotify_lego) · [GitHub Pages site](https://mathemagie.github.io/radio_spotify_lego/)

The Python terminal player lives in `src/lego_radio.py` and its unittest suite in `tests/`. A copy runs on the Raspberry Pi 3 Model B (`radiopi`) from `~/radio_spotify_lego/`, with its own `.venv`. The LEGO buttons are planned. Use the terminal to select tracks for now.

This workspace holds `test-micro.mp3` and `test-micro.wav`, versions of the same five-second tone. The WAV is stereo, 48 kHz, 16-bit PCM.

## Spotify over SSH

```sh
ssh aurelien@192.168.1.59
lego-radio
```

Use **↑/↓** to select a Liked Song, **/** to filter, **Enter** to play, and **d** to choose **LEGO Radio Soloist**. The terminal player controls Spotify Connect and playback requires Spotify Premium. Keep the token files in `~/.config/lego_radio/` private.

The official Spotify Soloist ARM64 binary is in `~/.local/bin/soloist`. For a new setup, generate a [Soloist API key](https://developer.spotify.com/dashboard/soloist) and run `~/.local/bin/lego-radio-soloist-setup` in an interactive SSH session. Enter the key at the hidden prompt. Select **LEGO Radio Soloist** in Spotify on a phone on the same network. The Soloist session persists in `~/.local/share/soloist/`. If the service exits with code 10, replace the binary from [Spotify's downloads page](https://developer.spotify.com/documentation/soloist/reference/downloads-and-updates).

## Bose Bluetooth Audio

The **Bose SoundLink Mini II** is paired over Bluetooth and selected as the PipeWire default output. The `lego-radio-soloist.service` unit is enabled for the user session and exposes the Soloist control socket on loopback.

```sh
systemctl --user status lego-radio-soloist.service
soloist ctl status
soloist ctl now
bluetoothctl devices Paired
wpctl status
arecord -l
```

If Bluetooth is software-blocked, run `/usr/sbin/rfkill unblock bluetooth` on the Pi. Reconnect the paired speaker with `bluetoothctl connect <address>`. If needed, use `wpctl set-default <sink-id>` with the Bose ID from `wpctl status`.

## Verification

The SSH interface loaded 604 Liked Songs. Selecting **Georgy Porgy** by TOTO in `lego-radio` started playback in Soloist, and PipeWire routed the stereo stream to the Bose. The five-second Bluetooth test tone was also confirmed audible. The former librespot service is disabled after playback failed with `audio key error 0 1`. Microphone capture remains unverified.

To replay the tone, run these commands from this workspace on the Mac after confirming the Bose is the active output.

```sh
scp test-micro.wav aurelien@192.168.1.59:~/test-micro.wav
ssh aurelien@192.168.1.59 'pw-play ~/test-micro.wav'
```

Run the app tests from `~/radio_spotify_lego` on the Pi with `PYTHONPATH=src .venv/bin/python -m unittest discover -s tests`.

## Naming and Contributions

Use lowercase, hyphen-separated asset names and the same base name for equivalent formats. Verify replacement fixture durations with `ffprobe`.

Git history is unavailable in this checkout. If submitting a change through Git, use a short imperative commit subject and describe the hardware and checks in the pull request. Keep credentials and device-specific settings out of committed files.
