# ARIS Express Docker Launcher

Run ARIS Express 2.4j isolated via Docker. No legacy JRE 1.8 required on your host system.

## Prerequisites
- **Docker** must be installed and running.
- **Linux:** User must be in the `docker` group (`sudo usermod -aG docker $USER` + relogin).
- **Windows:** Docker Desktop with WSL2 backend enabled.
- **Config/Lib-Files**: Paste the `client/config` & `client/lib` into the `app_data` folder.
## Usage

### Linux (Wayland/X11)
`chmod +x start.sh`  
`./start.sh`

### Windows (PowerShell)
Right-click `start.ps1` -> **Run with PowerShell**.

## Notes
- **Storage:** Models are saved locally in the `./ARIS_Models` folder.
- **Activation:** On launch, login with your ARIS Community account.
- **Structure:** Ensure `app_data/lib` and `app_data/config` are present before building.
