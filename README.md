# Apple Juice Squeezer 🔋💥

A simple macOS bash script to quickly drain a MacBook battery to 0% for calibration purposes.

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/fafeichter/AppleJuiceSqueezer/HEAD/run.sh)"
```
⚠️ **Disable the screen saver** and set the **display brightness to its maximum level!**

---

## How to Use

Follow these steps based on [iFixit's Battery Calibration Guide](https://www.ifixit.com/Wiki/Battery_Calibration):

1. Charge your MacBook to 100% and keep charging it for **at least two more hours**.
2. Disconnect the charger and run the script. Let it run until the MacBook **shuts off**.
3. Leave the MacBook unplugged and powered off for **at least five hours**.
4. Plug the charger back in and charge your MacBook **uninterrupted to 100%**.

![aa3c6860-3b70-41ca-9d17-0ca3f2a8f71c.jpeg](ifixit_battery_calibration.jpeg)