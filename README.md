# Ai Usage Reader

A free app that shows how much of your AI usage limits you have used, on your computer and on a small USB display.
The app also works without the display.

| System | Status |
|---|---|
| macOS | Available |
| Windows | Not available yet |
| Ubuntu | Not available yet |

## Set up on macOS

You need:

- A Mac with macOS 14 or later, Apple silicon or Intel
- An account for at least one of these: Claude, ChatGPT, Gemini, Antigravity, Copilot, Cursor
- For the display: a USB cable that carries data. Some cables only charge.

Follow the steps in order. Without the display, skip step 4.

### Step 1: Install CodexBar

[CodexBar](https://github.com/steipete/CodexBar) is a separate free app that reads your usage. Ai Usage Reader gets its
numbers from it.

1. Open the [CodexBar download page](https://github.com/steipete/CodexBar/releases/latest).
2. Under **Assets**, download `CodexBar-macos-universal-<version>.zip`. Do not take the file that ends in `.dSYM.zip`.
3. Open the zip file, then move **CodexBar** to your **Applications** folder.
4. Open CodexBar. If macOS asks whether you want to open it, choose **Open**. Its icon appears in the menu bar at the
   top of the screen, not in the Dock.

If you use Homebrew, you can run `brew install --cask codexbar` instead, then open CodexBar.

### Step 2: Sign in to your AI services

1. Click the CodexBar icon in the menu bar and open **Settings**, then **Providers**.
2. Turn on the AI services you use.
3. Sign in to each one:

   | AI | Name in CodexBar | How to sign in |
   |---|---|---|
   | Claude | Claude | Sign in to Claude Code (run `claude auth login` in Terminal), or to claude.ai in your browser |
   | ChatGPT | Codex | Sign in to the Codex CLI: run `codex login` in Terminal |
   | Gemini, personal account | Gemini | Set **Usage source** to **Gemini app**, then sign in to gemini.google.com in your browser |
   | Gemini, work or school account | Gemini | Keep **Usage source** on **Gemini CLI**, then sign in to the Gemini CLI |
   | Antigravity | Antigravity | Install its CLI (`brew install --cask antigravity-cli`), then choose **Login with Google** in CodexBar |
   | Copilot | Copilot | Sign in with GitHub in CodexBar |
   | Cursor | Grok Build (the new name of Cursor) | Sign in to the Cursor app, or to cursor.com in your browser |

4. If macOS asks for access to a saved login, check that the request comes from CodexBar, then allow it.
5. Click the CodexBar icon again. Continue when it shows usage for at least one AI.

### Step 3: Install Ai Usage Reader

1. Open **Terminal**: press Command + Space, type `Terminal`, then press Return.
2. Paste this line and press Return:

   ```bash
   curl -fsSL https://github.com/wonderschcom/ai-usage-reader-installer/releases/latest/download/install.sh | bash
   ```

3. The app opens by itself when the installation is done. Later, search for "Ai Usage Reader" in Spotlight, or open it
   from the `Applications` folder in your home folder.
4. Check the top of the window: **CodexBar** says "Running" and **CodexBar CLI** says "Installed". If not, press
   **Instructions** next to it.
5. Turn off the AI services you do not use.

Apple has not checked this app, because it does not have a paid Apple signature. Use the command above: if you download
the zip file with a browser instead, macOS blocks the app. The command puts the app in the `Applications` folder in your
home folder and opens it. It does not ask for your password. You can
[read the script](https://github.com/wonderschcom/ai-usage-reader-installer/releases/latest/download/install.sh) first.

### Step 4: Connect the display

1. Plug the display into your Mac. If macOS asks to allow the accessory to connect, choose **Allow**.
2. The screen shows "Waiting for data...".
3. Wait a few seconds. In the app, **Device** changes to "Connected".
4. If it does not, choose the port marked **ESP32** next to **Port**, then press **Connect**.
5. Press **Test**. The screen shows "TEST OK" for two seconds, and the app says "Test passed".

### Step 5: Check that it works

1. Press **Refresh** in the app. Each AI shows the percentage used and the time left.
2. The display shows the same numbers for one AI at a time.
3. Use the touch button on the display:
   - **Tap:** read the usage again
   - **Hold for 1 second:** show the next AI
4. Turn on **Start at login**, so the display works again after you restart your Mac.

You can close the window. The app stays in the menu bar and keeps updating the display, every 5 minutes unless you
change **Read every**. The display gets no new numbers while the app is closed with **Quit** or the Mac is asleep.

## Update

Run the install command again. It closes the running app and replaces it with the latest version. Your settings stay.

## Uninstall

1. In the app, turn off **Start at login**.
2. Click the menu bar icon and choose **Quit**.
3. Run this in Terminal to delete the app and its settings:

   ```bash
   rm -rf ~/Applications/"Ai Usage Reader.app"
   defaults delete com.wondersch.aiusagereader
   ```

## Common problems

| Problem | What to do |
|---|---|
| `curl: (22) The requested URL returned error: 404` | The download is not available right now. Try again later. |
| `Error: download failed` | Check your internet connection, then run the command again. |
| macOS says the app cannot be opened | Delete the copy you downloaded with a browser, then use the install command. |
| CodexBar says "Not installed" | Move CodexBar to the **Applications** folder, open it, then press **Refresh**. |
| An AI shows no usage, or an error | Check that CodexBar shows usage for that AI. If not, sign in again (step 2). Then press **Refresh**. |
| "No ports found" | Try another USB cable that carries data, or another USB port. |
| "Port is busy or access was denied" | Close other programs that use the port, such as Arduino Serial Monitor. |
| "Port is open, but the device does not answer" | Choose the port marked **ESP32**. If it is already chosen, unplug the display and plug it in again. |
| The display stays on "Waiting for data..." | Check that **Device** says "Connected", **Reading** is on and at least one AI shows usage. |
| The display says "Reading off" | Turn on **Reading** in the app. |

## Privacy

The app has no account and no analytics. It does not save or log your account email. CodexBar itself contacts the AI
services to read your usage.

## Licenses

Press **Licenses** in the app to read the licenses of the software it uses. The app uses libserialport, which is covered
by the GNU Lesser General Public License, version 3 or later. Its source code:
<https://github.com/sigrokproject/libserialport/tree/libserialport-0.1.1>

This project is not affiliated with CodexBar, Apple or any of the AI companies.
