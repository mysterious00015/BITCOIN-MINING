
<div align="center">

<br>

# MYSTERIOUS

### ₿ BITCOIN MINING

**BITCOIN MINING. REDEFINED.**

<br>

<img src="https://img.shields.io/badge/PRODUCT-BITCOIN%20MINING-991B1B?style=for-the-badge&labelColor=202020" />
<img src="https://img.shields.io/badge/PLATFORM-WINDOWS-444444?style=for-the-badge" />
<img src="https://img.shields.io/badge/ALGORITHM-SHA256d-555555?style=for-the-badge" />

<br><br>

*A focused and straightforward Bitcoin mining experience powered by Mysterious Miner.*

<br>

---

# ⭐ SUPPORT THE PROJECT

### ENJOYING MYSTERIOUS BITCOIN MINING?

**GIVE THIS REPOSITORY A STAR!**

If you find this project useful, consider giving it a ⭐ on GitHub.

Your support helps the project grow, motivates future development, and helps more people discover Mysterious Bitcoin Mining.

<br>

<a href="https://github.com/mysterious00015/BITCOIN-MINING/stargazers">
<img src="https://img.shields.io/badge/⭐%20STAR%20THIS%20REPOSITORY-SUPPORT%20DEVELOPMENT-991B1B?style=for-the-badge" />
</a>

<br><br>

**EVERY STAR COUNTS. THANK YOU FOR YOUR SUPPORT!**

---

</div>

## 01 — PROJECT OVERVIEW

**MYSTERIOUS BITCOIN MINING** is a Windows-based Bitcoin mining project powered by **Mysterious Miner**.

Built with an organized project structure, dedicated mining engine, configuration directory, and simple startup workflow.

The current release focuses on straightforward mining functionality, with additional configuration capabilities and platform support planned for future releases.

## 02 — FEATURES

| Feature | Description | Status |
|:---|:---|:---|
| Mysterious Miner | Integrated mining engine | Available |
| SHA256d | Mining algorithm | Available |
| Mining Pool | Pool connectivity | Available |
| Configuration Directory | Organized configuration files | Available |
| Quick Startup | Dedicated START.bat launcher | Available |
| Mining Batch Script | MINING.bat included | Available |
| Configuration Selection | Interactive configuration options | Coming Soon |
| CPU Thread Selection | Customize CPU threads | Coming Soon |
| Pool Selection | Select supported mining pools | Coming Soon |
| Advanced Settings | Additional mining preferences | Coming Soon |

## 03 — PLATFORM COMPATIBILITY

| Operating System | Status |
|:---|:---|
| Windows 10 (64-bit) | Supported |
| Windows 11 (64-bit) | Supported |
| macOS | Coming Soon |
| Linux | Coming Soon |
| Android | Coming Soon |

**Current release: Windows only.**

Additional platform compatibility is planned for future updates.

## 04 — BITCOIN WALLET SETUP — EXODUS

To receive Bitcoin mining payouts, you need a Bitcoin receiving address.

We recommend **[Exodus Wallet](https://www.exodus.com/download)**, a self-custody cryptocurrency wallet that supports Bitcoin (BTC).

### DOWNLOAD EXODUS WALLET

<div align="center">

<a href="https://www.exodus.com/download">
<img src="https://img.shields.io/badge/DOWNLOAD-EXODUS%20WALLET-991B1B?style=for-the-badge" />
</a>

**Official Download:** https://www.exodus.com/download

</div>

### STEP 01 — INSTALL EXODUS

1. Visit the official Exodus website.
2. Download Exodus for your device.
3. Run the installer.
4. Open Exodus after installation.

### STEP 02 — CREATE YOUR WALLET

1. Open Exodus.
2. Follow the wallet setup instructions.
3. Create a new wallet.
4. Complete the wallet backup process.
5. Set a strong password if prompted.

### STEP 03 — BACK UP YOUR WALLET

Your 12-word Secret Key is essential for recovering your wallet.

- Write down your 12-word Secret Key in the correct order.
- Keep it somewhere private and secure.
- Store your backup offline.
- Never share it with anyone.
- Never enter it into mining software or a mining pool.

Official backup guide:

https://www.exodus.com/support/en/articles/8598620-how-do-i-always-have-access-to-my-wallet-with-my-12-word-secret-key

### STEP 04 — GET YOUR BITCOIN RECEIVING ADDRESS

1. Open Exodus.
2. Navigate to **Wallet**.
3. Select **Bitcoin (BTC)**.
4. Select the Bitcoin network if prompted.
5. Click **Receive**.
6. Copy your Bitcoin receiving address.
7. Verify that the selected asset and network are Bitcoin (BTC).

Your Bitcoin receiving address is what you provide to a supported mining pool to receive payouts.

Official receiving guide:

https://www.exodus.com/support/en/articles/8616180-how-do-i-receive-bitcoin-and-crypto-in-exodus

### STEP 05 — CONNECT YOUR WALLET TO YOUR MINING POOL

1. Open your mining pool website or mining configuration.
2. Find the Bitcoin wallet address or payout address field.
3. Paste your Exodus Bitcoin receiving address.
4. Verify the address carefully.
5. Save your configuration.
6. Check the mining pool's payout requirements.

**IMPORTANT:** Your mining pool must support Bitcoin (BTC) payouts and accept your wallet address format. Exodus does not automatically connect to your miner or mining pool.

### WALLET SECURITY

- Never share your 12-word Secret Key.
- Never share your private keys.
- Never enter your recovery phrase into a mining application.
- Always verify the Bitcoin receiving address.
- Use trusted wallet download links only.
- Check the mining pool's payout threshold and fees.

## 05 — PROJECT STRUCTURE

```text
MYSTERIOUS-BITCOIN-MINER/
│
├── config/
│   └── Configuration files
│
├── engine/
│   ├── libcurl-4.dll
│   ├── libgcc_s_seh-1.dll
│   ├── libstdc++-6.dll
│   ├── libwinpthread-1.dll
│   ├── mysterious miner.exe
│   └── zlib1.dll
│
├── MINING.bat
├── README.md
└── START.bat
```

*The configuration directory may contain additional files depending on the release.*

## 06 — SYSTEM REQUIREMENTS

**Operating System**

- Windows 10 (64-bit)
- Windows 11 (64-bit)

**Hardware & Connectivity**

- Compatible CPU
- Active internet connection
- Adequate system cooling
- Bitcoin wallet address
- SHA256d-compatible mining pool

## 07 — INSTALLATION

### METHOD 01 — DOWNLOAD ZIP

1. Visit the official GitHub repository.
2. Click the green **Code** button.
3. Select **Download ZIP**.
4. Extract the downloaded archive.
5. Open the `MYSTERIOUS-BITCOIN-MINER` directory.

**Official Repository**

https://github.com/mysterious00015/BITCOIN-MINING

**Direct ZIP Download**

https://github.com/mysterious00015/BITCOIN-MINING/archive/refs/heads/main.zip

### METHOD 02 — GIT CLONE

Open Command Prompt, PowerShell, or Windows Terminal.

**Step 01 — Clone Repository**

```bash
git clone https://github.com/mysterious00015/BITCOIN-MINING.git
```

**Step 02 — Enter Project Directory**

```bash
cd BITCOIN-MINING
```

**Step 03 — Verify Project Files**

```cmd
dir
```

## 08 — START MINING

### WINDOWS 10 / 11

The primary startup launcher is `START.bat`.

**QUICK START**

1. Open the project directory.
2. Locate `START.bat`.
3. Double-click the file.
4. Mysterious Miner will launch.
5. Monitor the mining output.

**Command Prompt**

```cmd
START.bat
```

**PowerShell**

```powershell
.\START.bat
```

**IMPORTANT:** Keep the `config` and `engine` folders together with the batch files. Do not move the miner executable or its required DLL files out of the `engine` directory.

## 09 — ENGINE COMPONENTS

The `engine` directory contains the mining executable and supporting runtime libraries.

| File | Component |
|:---|:---|
| mysterious miner.exe | Mining executable |
| libcurl-4.dll | Network library |
| libgcc_s_seh-1.dll | GCC runtime |
| libstdc++-6.dll | C++ runtime |
| libwinpthread-1.dll | Threading runtime |
| zlib1.dll | Compression library |

Keep the supporting files alongside the mining executable.

## 10 — CONFIGURATION MANAGEMENT

**UPCOMING FEATURE**

A dedicated configuration selection system is planned to give users more flexibility and control.

**Planned Capabilities**

- CPU thread selection
- Mining pool selection
- Bitcoin wallet configuration
- Mining performance preferences
- Custom configuration profiles
- Configuration management interface
- Easy configuration switching

These features are planned for future releases and are not currently available.

## 11 — DEVELOPMENT ROADMAP

| Development | Status |
|:---|:---|
| Windows compatibility | Available |
| Mysterious Miner integration | Available |
| Organized engine directory | Available |
| Configuration selection | Planned |
| CPU thread selection | Planned |
| Mining pool selection | Planned |
| macOS compatibility | Planned |
| Linux compatibility | Planned |
| Advanced configuration | Planned |
| Additional improvements | Planned |

*Roadmap items are subject to development and testing.*

## 12 — TROUBLESHOOTING

**START.bat does not launch**

- Verify that the project was extracted completely.
- Check that the `engine` directory exists.
- Verify that `mysterious miner.exe` is present.
- Check whether Windows Security has quarantined a required file.
- Ensure all required DLL files are present.

**Mining engine fails to start**

- Keep the executable and DLL files together.
- Verify the configuration files.
- Check the mining engine output for errors.

**Mining pool connection problems**

- Check your internet connection.
- Verify the configured pool address and port.
- Confirm SHA256d compatibility.
- Verify that your pool accepts your Bitcoin wallet address.

**Performance problems**

- Monitor CPU temperature and usage.
- Avoid excessive CPU thread usage.
- Maintain adequate system cooling.

## 13 — SECURITY & DISCLAIMER

- Mining rewards are not guaranteed.
- CPU mining Bitcoin is generally less competitive than specialized ASIC mining.
- Electricity costs may exceed mining revenue.
- Only use trusted mining software and mining pools.
- Never share wallet private keys or recovery phrases.
- Run mining software only on devices you own or are authorized to use.
- Verify wallet addresses before configuring mining payouts.
- Exodus is a third-party wallet and is not affiliated with Mysterious Bitcoin Mining.

---

<div align="center">

# ⭐ LIKE THIS PROJECT?

## SUPPORT MYSTERIOUS BITCOIN MINING

If this project has been useful to you, please consider starring the repository.

Your star is a simple way to support continued development and help this project reach more people.

<br>

<a href="https://github.com/mysterious00015/BITCOIN-MINING/stargazers">
<img src="https://img.shields.io/badge/⭐%20STAR%20THE%20REPOSITORY-THANK%20YOU-991B1B?style=for-the-badge" />
</a>

<br><br>

### MYSTERIOUS

**₿ BITCOIN MINING**

*ENGINEERED FOR SIMPLICITY.*

<br>

[GitHub Repository](https://github.com/mysterious00015/BITCOIN-MINING)

<br>

<sub>© MYSTERIOUS. ALL RIGHTS RESERVED.</sub>

</div>
