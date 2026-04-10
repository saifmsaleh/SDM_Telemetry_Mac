# SDM Telemetry Mac

Mac-compatible launchers and dashboard wrapper for the SDM Telemetry project.

This repo does **not** replace the main firmware/dashboard code. It provides macOS scripts and a mac-friendly dashboard launcher that point at the main repo.

## Requirements

- macOS
- Python 3.x (with Tkinter)
- pyserial (`pip3 install pyserial`)
- Pillow is optional (logo rendering)
- ESP-IDF (only if you want `idf_monitor.py` for AP/STA/range-test monitors)

Recommended install via Homebrew:

```bash
brew install python
python3 -m pip install --user pyserial pillow
```

Tkinter on mac should come with the Homebrew Python build.

## Setup

1) Clone the main repo:

```bash
git clone https://github.com/saifmsaleh/SDM_Telemetry.git
```

2) Edit `config.env` in this repo:

```
REPO_DIR="$HOME/mm-iot-esp32"
PYTHON_BIN="python3"
```

3) Optional: set `IDF_PATH` in your shell if you want ESP-IDF monitors:

```
export IDF_PATH="$HOME/esp/esp-idf"
```

## Usage

List ports:

```bash
./list_ports.sh
```

Run the dashboard:

```bash
./open_dashboard.sh /dev/cu.usbserial-XXXX
```

Run AP/STA monitors (telemetry firmware):

```bash
./open_ap_monitor.sh /dev/cu.usbserial-AP
./open_sta_monitor.sh /dev/cu.usbserial-STA
```

Run RP2350 raw monitor:

```bash
./open_rp2350_monitor.sh /dev/cu.usbserial-RP
```

Run range-test monitors:

```bash
./open_range_test_ap.sh /dev/cu.usbserial-AP
./open_range_test_sta.sh /dev/cu.usbserial-STA
```

## Notes

- `open_dashboard.sh` runs `can_dashboard_gui_mac.py`, which swaps Windows-only fonts for mac-safe fonts and uses `SDM_DASHBOARD_DIR` to locate assets in the main repo.
- The main telemetry firmware lives in `SDM_Telemetry/examples` (ESP-IDF projects). This repo only provides macOS launch scripts.

## License

See the main repo if you need licensing details.