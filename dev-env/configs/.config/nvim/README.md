# Neovim

기본 Neovim에 파일 찾기 플러그인 CtrlP만 사용합니다. 플러그인 관리자는 없습니다.

- 설정 원본: `configs/.config/nvim/init.lua`
- 설치: 이 저장소 루트에서 `./install_scripts/neovim.sh` (Neovim 및 CtrlP)
- 적용: 이 저장소 루트에서 `./copy_configs.sh`
- 실행: `nvim`

CtrlP는 `~/.local/share/nvim/site/pack/plugins/start/ctrlp`에 설치됩니다. Neovim의 기본 패키지 기능이 자동으로 불러옵니다. `Ctrl-P` 또는 `:CtrlP`로 파일 이름을 찾고, `:CtrlPBuffer`로 열린 버퍼를 찾습니다. 프로젝트 전체 파일의 **내용** 검색 기능은 아닙니다.

불편한 점이 생기면 먼저 `:help`와 기본 기능을 확인하고, 필요한 설정만 `init.lua`에 추가합니다. 플러그인은 필요한 이유를 설명할 수 있을 때 추가합니다.

`y`로 복사(yank)한 내용은 macOS 시스템 클립보드에도 들어갑니다 (`clipboard=unnamedplus`). 이 설정은 삭제(`d`, `x`) 등 기본 레지스터를 쓰는 작업에도 적용됩니다.
