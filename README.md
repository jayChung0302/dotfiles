# Dotfiles

macOS (Apple Silicon) 개발 환경 설정

## 구성

```
~/.dotfiles/
├── nvim/          # Neovim 설정 -> ~/.config/nvim
├── tmux/          # tmux 설정 -> ~/.tmux.conf
├── install.sh     # 심링크 설치 스크립트
└── README.md
```

## 설치

```bash
git clone https://github.com/YOUR_USERNAME/dotfiles.git ~/.dotfiles
cd ~/.dotfiles
./install.sh
```

---

## Neovim

Python / FastAPI / ML 개발 최적화 설정

자세한 내용: [nvim/README.md](nvim/README.md)

### 주요 기능
- LSP (Pyright) + 자동완성
- 디버깅 (DAP)
- 저장 시 자동 포맷 (isort -> black)
- Telescope + NERDTree
- 4가지 테마

---

## tmux

### Prefix
`Ctrl+a` (기본 `Ctrl+b`에서 변경)

### 키 바인딩

| 키 | 설명 |
|----|------|
| `prefix + r` | 설정 리로드 |
| `prefix + \|` | 세로 분할 |
| `prefix + -` | 가로 분할 |
| `prefix + c` | 새 윈도우 (현재 경로 유지) |
| `prefix + h/j/k/l` | pane 이동 (vim 스타일) |
| `prefix + H/J/K/L` | pane 리사이즈 |
| `prefix + </>` | 윈도우 순서 변경 |

### 복사 모드 (vi 스타일)
| 키 | 설명 |
|----|------|
| `prefix + [` | 복사 모드 진입 |
| `v` | 선택 시작 |
| `y` | 복사 (클립보드) |
| `Escape` | 취소 |

---

## 의존성 설치

```bash
# Homebrew
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# 필수 패키지
brew install neovim tmux git ripgrep fd tree-sitter

# 폰트
brew tap homebrew/cask-fonts
brew install --cask font-jetbrains-mono-nerd-font

# Python (uv)
curl -LsSf https://astral.sh/uv/install.sh | sh
```

---

## 추가 설정 (선택)

나중에 추가할 수 있는 설정들:
- `zsh/` - zshrc, aliases
- `git/` - gitconfig, gitignore_global
- `alacritty/` - 터미널 설정
