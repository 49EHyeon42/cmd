# CMD

## Claude

### 1. 조건

- Windows 10/11 환경
- WSL이 설치되어 있어야 함 (`wsl --version`으로 확인 가능)
- CMD 또는 PowerShell로 실행

### 2. 설치

#### 소스 코드 다운로드

아래 명령어를 실행하여 원하는 디렉터리에 저장합니다. 예시에서는 `D:\` 드라이브를 사용합니다.

```powershell
cd /d D:\
git clone https://github.com/49EHyeon42/cmd.git
```

#### 환경 변수 설정

Windows에서 시스템 환경 변수 편집 창을 열어, 스크립트 실행에 필요한 변수를 추가합니다.

> **참고**
>
> 설치 과정에서 `%USERPROFILE%\Downloads\WSL` 디렉터리가 자동 생성되며, WSL 관련 설치 파일이 해당 경로에 저장됩니다.

![Claude 1](./images/claude_1.png)
![Claude 2](./images/claude_2.png)
![Claude 3](./images/claude_3.png)

#### 실행

```powershell
claude
```

### 3. 결과

위 명령을 실행하면 Claude Code CLI가 시작되며, 터미널에서 직접 명령을 입력하여 사용할 수 있습니다.

![Claude 4](./images/claude_4.png)

### 4. 기타

#### WSL 인스턴스 삭제

기존에 설치된 WSL 인스턴스를 삭제하려면 아래 명령어를 실행합니다.

```powershell
wsl --unregister debian_claude
```
