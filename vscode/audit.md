# Audit Ekstensi VS Code

Hasil pemindaian `~/.vscode/extensions`, 30 Nov 2026.

| | |
|---|---|
| Folder ekstensi | 152 unik |
| Ukuran total | 2488 MB |
| Duplikat versi lama | **410 MB** bisa dibebaskan |
| Kandidat tidak dipakai | 31 ekstensi, **359 MB** |
| Potensi total | **±769 MB** |

## 1. Duplikat versi (aman, tanpa kehilangan fitur)

| Ekstensi | Versi terpasang | Sisa setelah bersih |
|---|---|---|
| `vadimcn.vscode-lldb` | 4 (1.10.0, 1.11.5, 1.11.3, 1.11.0) | 1.11.5 |
| `platformio.platformio-ide` | 2 (3.3.3-darwin-arm64, 3.3.4-darwin-arm64) | 3.3.4-darwin-arm64 |
| `katsute.code-background` | 2 (7.0.1, 7.0.0) | 7.0.1 |

## 2. Kandidat tidak dipakai

| Ekstensi | Ukuran | Alasan |
|---|---|---|
| `graphql.vscode-graphql` | 93 MB | GraphQL — tidak dipakai |
| `prisma.prisma` | 61 MB | Prisma — pakai PocketBase/Supabase |
| `octref.vetur` | 61 MB | Vetur = Vue 2; Vue 3 pakai Volar |
| `vscjava.vscode-gradle` | 38 MB | Gradle/Java — tidak ada Java |
| `vscodeshift.mui-snippets` | 35 MB | MUI — pakai NaiveUI/Tailwind |
| `chris-noring.node-snippets` | 11 MB | snippet tumpang tindih |
| `apollographql.vscode-apollo` | 8 MB | GraphQL — tidak dipakai |
| `msjsdiag.vscode-react-native` | 8 MB | React Native — mobile-mu Flutter |
| `drblury.protobuf-vsc` | 7 MB | protobuf — tidak dipakai |
| `burkeholland.simple-react-snippets` | 6 MB | snippet React — duplikat |
| `ms-dotnettools.vscode-dotnet-runtime` | 6 MB | .NET — tidak dipakai |
| `adpyke.codesnap` | 6 MB | screenshot kode — jarang |
| `ms-azuretools.vscode-containers` | 4 MB | redundan dengan docker.docker |
| `leonardssh.vscord` | 4 MB | Discord presence — kosmetik |
| `icrawl.discord-vscode` | 2 MB | Discord presence — kosmetik |
| `donjayamanne.jquerysnippets` | 2 MB | jQuery — tidak dipakai |
| `franneck94.c-cpp-runner` | 2 MB | redundan dengan PlatformIO |
| `angelmaneuver.wallpaper-setting` | 1 MB | wallpaper editor — tidak perlu |
| `expresssnippets.vscode-express-snippets` | 1 MB | Express — pakai Go/Bun |
| `thebarkman.vscode-djaneiro` | 1 MB | .NET — tidak dipakai |
| `danielpinto8zz6.c-cpp-compile-run` | 0 MB | redundan dengan PlatformIO |
| `zolardev.js-runner` | 0 MB | redundan dengan code-runner |
| `adrianwilczynski.alpine-js-intellisense` | 0 MB | Alpine.js — tidak dipakai |
| `rodrigovallades.es7-react-js-snippets` | 0 MB | snippet React — duplikat |
| `equimper.react-native-react-redux` | 0 MB | React Native — tidak dipakai |
| `graphql.vscode-graphql-syntax` | 0 MB | GraphQL — tidak dipakai |
| `donjayamanne.python-extension-pack` | 0 MB | redundan dengan ms-python.python |
| `mquandalle.graphql` | 0 MB | GraphQL — tidak dipakai |
| `kelset.rn-full-pack` | 0 MB | React Native — tidak dipakai |
| `xabikos.javascriptsnippets` | 0 MB | snippet tumpang tindih |
| `sperovita.alpinejs-syntax-highlight` | 0 MB | Alpine.js — tidak dipakai |

## 3. Yang dipertahankan

Kelompok inti sesuai stack: **Python** (ms-python, pylance, debugpy, jupyter),
**C++/IoT** (cpptools, cmake, PlatformIO, Wokwi), **Web** (Vue, Astro, Tailwind,
Prettier, ESLint, snippet inti), **Go**, **Rust**, **Flutter/Dart**,
**PHP/Laravel** (untuk proyek MTs), plus tooling umum (Docker, GitLens, icons, theme).

## 4. Cara pakai

```bash
cd ~/Documents/deepseek-harness/default-workspace/rice/vscode
./prune.sh          # pratinjau saja, tidak menghapus apa pun
./prune.sh apply    # benar-benar menghapus
```

Setelah `apply`, tutup dan buka VS Code. Kalau ada ekstensi yang ternyata
dibutuhkan, pasang ulang dari marketplace — tidak ada yang permanen.

