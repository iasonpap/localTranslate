# LocalTranslate

Offline machine translation setup powered by [Argos Translate](https://github.com/argosopentech/argos-translate) and [LibreTranslate](https://github.com/LibreTranslate/LibreTranslate). Fully self-hosted, no internet required after initial setup.

## Prerequisites

- **Windows:** Windows with [WSL](https://docs.microsoft.com/en-us/windows/wsl/install) installed + [Miniconda](https://docs.conda.io/en/latest/miniconda.html) inside WSL
- **Linux:** Ubuntu, Arch, or similar distro with [Miniconda](https://docs.conda.io/en/latest/miniconda.html) installed
- **All platforms:** [LibreFox](https://librefox.org/) (or any browser) as your default browser

## Directory Structure

```
localtranslate/
├── README.md
├── .gitignore
├── environment.yml
├── icons/                          # Shortcut icons
│   ├── localTranslateIcon.ico
│   └── localTranslateIcon-nobg.ico
├── lib/                            # Third-party code (submodules)
│   ├── argos-translate/             # Argos Translate submodule
│   └── LibreTranslate/             # LibreTranslate submodule
├── LocalTranslate.bat               # Windows launcher (WSL)
└── LocalTranslate.sh               # Linux launcher
```

## Setup

### 1. (Optional) Fork the repository

If you want your own copy on GitHub:

1. Go to: https://github.com/iasonpap/localTranslate
2. Click **Fork** (top-right)
3. Replace the URL below with your own fork: `git@github.com:<YOUR_GITHUB>/localTranslate.git`

### 2. Clone the repository

```bash
git clone git@github.com:iasonpap/localTranslate.git
cd localTranslate
```
or if you forked the repo

```bash
git clone git@github.com:<YOUR_GITHUB>/localTranslate.git
cd localTranslate
```

### 3. Initialize submodules

```bash
git submodule update --init --recursive
```

### 4. Create the conda environment

```bash
conda env create -f environment.yml
conda activate localtranslate
```

*(Alternatively, install packages directly with pip: `pip install argostranslate LibreTranslate`)*

### 5. Download language models

```bash
argospm update
argospm install translate-es_en translate-en_es translate-en_el translate-el_en translate-fr_en translate-en_fr
```

> **Note:** Some language pairs (e.g., Spanish to Greek, Spanish to French) do not have direct models. Argos Translate automatically pivots through English when a direct model is unavailable.

## Creating the Shortcut

---

### **Windows**

#### 1. Create a shortcut to `LocalTranslate.bat`

Right-click `LocalTranslate.bat` -> **Create shortcut**. Move the shortcut to your desktop or Start Menu.

#### 2. Change the shortcut icon

1. Right-click the shortcut -> **Properties**
2. Click **Change Icon...**
3. Browse to `icons/localTranslateIcon-nobg.ico` inside the repository
4. Select the `.ico` file and confirm

---

### **Linux** (Ubuntu / Arch)

#### 1. Make the launcher script executable

```bash
chmod +x LocalTranslate.sh
```

#### 2. Create a desktop entry

Create a file at `~/.local/share/applications/localtranslate.desktop` with the following content:

```ini
[Desktop Entry]
Name=LocalTranslate
Comment=Offline machine translation
Exec=/full/path/to/localtranslate/LocalTranslate.sh
Icon=/full/path/to/localtranslate/icons/localTranslateIcon-nobg.png
Terminal=true
Type=Application
Categories=Utility;
```

> **Note:** Replace `/full/path/to/localtranslate/` with the actual absolute path to your cloned repository (e.g., `/home/yourusername/localtranslate/`).

#### 3. Update desktop database

```bash
# Ubuntu / Debian
update-desktop-database ~/.local/share/applications/

# Arch / Manjaro
update-desktop-database ~/.local/share/applications/
```

The launcher will now appear in your application menu.

#### 4. (Optional) Add to desktop or panel/dock

- **GNOME:** Open the app from the application menu, then right-click it -> **Add to Favorites**, or drag the `.desktop` file to the dock.
- **KDE/Plasma:** Drag the `.desktop` file from the file manager to the panel or desktop.
- ** XFCE:** Right-click the panel -> **Add new items** -> **Launcher** and browse to the `.desktop` file.

---

## Usage

Double-click the shortcut (or run `./LocalTranslate.sh` on Linux). It will:

1. Open your browser to `http://localhost:5100`
2. Start LibreTranslate in the terminal

Open your browser at `http://localhost:5100` to use the translation interface.

## Language Pairs Available

| From | To | Notes |
|------|-----|-------|
| Spanish (es) | English (en) | Direct model |
| English (en) | Spanish (es) | Direct model |
| English (en) | Greek (el) | Direct model |
| Greek (el) | English (en) | Direct model |
| French (fr) | English (en) | Direct model |
| English (en) | French (fr) | Direct model |
| Spanish (es) | Greek (el) | Pivots via English |
| Greek (el) | Spanish (es) | Pivots via English |
| Spanish (es) | French (fr) | Pivots via English |
| French (fr) | Spanish (es) | Pivots via English |
| Greek (el) | French (fr) | Pivots via English |
| French (fr) | Greek (el) | Pivots via English |

## Troubleshooting

**Port 5100 already in use:**

Change the port in `LocalTranslate.bat` (Windows) or `LocalTranslate.sh` (Linux) to something else (e.g., `--port 5000`) and update the URL accordingly.

**Models not found after clone:**

Run `argospm update && argospm install <model_name>` to re-download models.

**WSL command not found (Windows):**

Make sure WSL is installed and `wsl.exe` is in your Windows PATH.

**conda: command not found (Linux):**

Make sure Miniconda/Anaconda is installed and initialized. Run:

```bash
eval "$(conda shell.bash hook)"
```

Then try again.
