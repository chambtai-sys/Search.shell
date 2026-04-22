# 🔍 Search.shell (S.S)

**A professional, fast, and multi-engine web search utility for Microsoft PowerShell.**

![PowerShell](https://img.shields.io/badge/PowerShell-%235391FE.svg?style=for-the-badge&logo=powershell&logoColor=white)
![License: MIT](https://img.shields.io/badge/License-MIT-green.svg?style=for-the-badge)

Search.shell (S.S) allows you to perform web searches across multiple search engines directly from your PowerShell terminal. It automates the process of URL construction and browser launching, making your research workflow seamless.

## ✨ Features

- **🚀 Instant Search**: Type `ss "query"` and see results in your default browser immediately.
- **🛠️ Multi-Engine Support**: Switch between **Google**, **Bing**, **DuckDuckGo**, **StackOverflow**, and **GitHub**.
- **💬 Interactive Mode**: Simply type `ss` to enter a guided search prompt.
- **⚡ Aliased**: Includes a built-in `ss` alias for speed.
- **🛡️ Safe & Lightweight**: Pure PowerShell script; no external dependencies or API keys required.

## 🛠️ Installation

1. **Clone the repository**:
   ```powershell
   git clone https://github.com/chambtai-sys/Search.shell.git
   cd Search.shell
   ```

2. **Import the module**:
   ```powershell
   . ./S.S.ps1
   ```

3. **(Optional) Add to Profile**:
   To use `ss` in every terminal session, add the import line to your PowerShell profile:
   ```powershell
   Add-Content -Path $PROFILE -Value ". '$HOME/Path/To/Search.shell/S.S.ps1'"
   ```

## 🚀 Usage

### Basic Search
```powershell
ss "PowerShell regex help"
```

### Choose an Engine
```powershell
ss -Query "npm install error" -Engine StackOverflow
```

### Interactive Mode
```powershell
ss
```

## 📁 Project Structure

```text
Search.shell/
├── S.S.ps1        # The main PowerShell script
├── README.md      # Documentation
└── LICENSE        # MIT License
```

## 📜 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.
