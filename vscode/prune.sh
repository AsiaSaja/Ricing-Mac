#!/usr/bin/env bash
# Bersihkan ekstensi VS Code yang tidak dipakai.
# Jalankan tanpa argumen = hanya MENAMPILKAN. Dengan 'apply' = benar-benar menghapus.
set -uo pipefail
APPLY="${1:-}"
EXT="$HOME/.vscode/extensions"

echo "== 1. Duplikat versi lama (aman) =="
if [ "$APPLY" = "apply" ]; then rm -rf "$EXT/$EXT/vadimcn.vscode-lldb-1.10.0"; echo "  hapus $EXT/vadimcn.vscode-lldb-1.10.0"; else echo "  akan menghapus: $EXT/vadimcn.vscode-lldb-1.10.0  (versi lama)"; fi
if [ "$APPLY" = "apply" ]; then rm -rf "$EXT/$EXT/vadimcn.vscode-lldb-1.11.0"; echo "  hapus $EXT/vadimcn.vscode-lldb-1.11.0"; else echo "  akan menghapus: $EXT/vadimcn.vscode-lldb-1.11.0  (versi lama)"; fi
if [ "$APPLY" = "apply" ]; then rm -rf "$EXT/$EXT/vadimcn.vscode-lldb-1.11.3"; echo "  hapus $EXT/vadimcn.vscode-lldb-1.11.3"; else echo "  akan menghapus: $EXT/vadimcn.vscode-lldb-1.11.3  (versi lama)"; fi
if [ "$APPLY" = "apply" ]; then rm -rf "$EXT/$EXT/katsute.code-background-7.0.0"; echo "  hapus $EXT/katsute.code-background-7.0.0"; else echo "  akan menghapus: $EXT/katsute.code-background-7.0.0  (versi lama)"; fi
if [ "$APPLY" = "apply" ]; then rm -rf "$EXT/$EXT/platformio.platformio-ide-3.3.3-darwin-arm64"; echo "  hapus $EXT/platformio.platformio-ide-3.3.3-darwin-arm64"; else echo "  akan menghapus: $EXT/platformio.platformio-ide-3.3.3-darwin-arm64  (versi lama)"; fi

echo ""; echo "== 2. Ekstensi yang tidak dipakai =="
if [ "$APPLY" = "apply" ]; then code --uninstall-extension adpyke.codesnap >/dev/null 2>&1 && echo "  uninstall adpyke.codesnap"; else echo "  akan menghapus: adpyke.codesnap  —  screenshot kode — jarang"; fi
if [ "$APPLY" = "apply" ]; then code --uninstall-extension adrianwilczynski.alpine-js-intellisense >/dev/null 2>&1 && echo "  uninstall adrianwilczynski.alpine-js-intellisense"; else echo "  akan menghapus: adrianwilczynski.alpine-js-intellisense  —  Alpine.js — tidak dipakai"; fi
if [ "$APPLY" = "apply" ]; then code --uninstall-extension angelmaneuver.wallpaper-setting >/dev/null 2>&1 && echo "  uninstall angelmaneuver.wallpaper-setting"; else echo "  akan menghapus: angelmaneuver.wallpaper-setting  —  wallpaper editor — tidak perlu"; fi
if [ "$APPLY" = "apply" ]; then code --uninstall-extension apollographql.vscode-apollo >/dev/null 2>&1 && echo "  uninstall apollographql.vscode-apollo"; else echo "  akan menghapus: apollographql.vscode-apollo  —  GraphQL — tidak dipakai"; fi
if [ "$APPLY" = "apply" ]; then code --uninstall-extension burkeholland.simple-react-snippets >/dev/null 2>&1 && echo "  uninstall burkeholland.simple-react-snippets"; else echo "  akan menghapus: burkeholland.simple-react-snippets  —  snippet React — duplikat"; fi
if [ "$APPLY" = "apply" ]; then code --uninstall-extension chris-noring.node-snippets >/dev/null 2>&1 && echo "  uninstall chris-noring.node-snippets"; else echo "  akan menghapus: chris-noring.node-snippets  —  paket snippet — tumpang tindih"; fi
if [ "$APPLY" = "apply" ]; then code --uninstall-extension danielpinto8zz6.c-cpp-compile-run >/dev/null 2>&1 && echo "  uninstall danielpinto8zz6.c-cpp-compile-run"; else echo "  akan menghapus: danielpinto8zz6.c-cpp-compile-run  —  redundan dengan PlatformIO"; fi
if [ "$APPLY" = "apply" ]; then code --uninstall-extension donjayamanne.jquerysnippets >/dev/null 2>&1 && echo "  uninstall donjayamanne.jquerysnippets"; else echo "  akan menghapus: donjayamanne.jquerysnippets  —  jQuery — tidak dipakai"; fi
if [ "$APPLY" = "apply" ]; then code --uninstall-extension donjayamanne.python-extension-pack >/dev/null 2>&1 && echo "  uninstall donjayamanne.python-extension-pack"; else echo "  akan menghapus: donjayamanne.python-extension-pack  —  redundan dengan ms-python.python"; fi
if [ "$APPLY" = "apply" ]; then code --uninstall-extension drblury.protobuf-vsc >/dev/null 2>&1 && echo "  uninstall drblury.protobuf-vsc"; else echo "  akan menghapus: drblury.protobuf-vsc  —  protobuf — tidak dipakai"; fi
if [ "$APPLY" = "apply" ]; then code --uninstall-extension equimper.react-native-react-redux >/dev/null 2>&1 && echo "  uninstall equimper.react-native-react-redux"; else echo "  akan menghapus: equimper.react-native-react-redux  —  React Native — tidak dipakai"; fi
if [ "$APPLY" = "apply" ]; then code --uninstall-extension expresssnippets.vscode-express-snippets >/dev/null 2>&1 && echo "  uninstall expresssnippets.vscode-express-snippets"; else echo "  akan menghapus: expresssnippets.vscode-express-snippets  —  Express — kamu pakai Go/Bun"; fi
if [ "$APPLY" = "apply" ]; then code --uninstall-extension franneck94.c-cpp-runner >/dev/null 2>&1 && echo "  uninstall franneck94.c-cpp-runner"; else echo "  akan menghapus: franneck94.c-cpp-runner  —  redundan dengan PlatformIO"; fi
if [ "$APPLY" = "apply" ]; then code --uninstall-extension graphql.vscode-graphql >/dev/null 2>&1 && echo "  uninstall graphql.vscode-graphql"; else echo "  akan menghapus: graphql.vscode-graphql  —  GraphQL — tidak dipakai"; fi
if [ "$APPLY" = "apply" ]; then code --uninstall-extension graphql.vscode-graphql-syntax >/dev/null 2>&1 && echo "  uninstall graphql.vscode-graphql-syntax"; else echo "  akan menghapus: graphql.vscode-graphql-syntax  —  GraphQL — tidak dipakai"; fi
if [ "$APPLY" = "apply" ]; then code --uninstall-extension icrawl.discord-vscode >/dev/null 2>&1 && echo "  uninstall icrawl.discord-vscode"; else echo "  akan menghapus: icrawl.discord-vscode  —  Discord presence — kosmetik"; fi
if [ "$APPLY" = "apply" ]; then code --uninstall-extension kelset.rn-full-pack >/dev/null 2>&1 && echo "  uninstall kelset.rn-full-pack"; else echo "  akan menghapus: kelset.rn-full-pack  —  React Native — tidak dipakai"; fi
if [ "$APPLY" = "apply" ]; then code --uninstall-extension leonardssh.vscord >/dev/null 2>&1 && echo "  uninstall leonardssh.vscord"; else echo "  akan menghapus: leonardssh.vscord  —  Discord presence — kosmetik"; fi
if [ "$APPLY" = "apply" ]; then code --uninstall-extension mquandalle.graphql >/dev/null 2>&1 && echo "  uninstall mquandalle.graphql"; else echo "  akan menghapus: mquandalle.graphql  —  GraphQL — tidak dipakai"; fi
if [ "$APPLY" = "apply" ]; then code --uninstall-extension ms-azuretools.vscode-containers >/dev/null 2>&1 && echo "  uninstall ms-azuretools.vscode-containers"; else echo "  akan menghapus: ms-azuretools.vscode-containers  —  redundan dengan docker.docker"; fi
if [ "$APPLY" = "apply" ]; then code --uninstall-extension ms-dotnettools.vscode-dotnet-runtime >/dev/null 2>&1 && echo "  uninstall ms-dotnettools.vscode-dotnet-runtime"; else echo "  akan menghapus: ms-dotnettools.vscode-dotnet-runtime  —  .NET — tidak dipakai"; fi
if [ "$APPLY" = "apply" ]; then code --uninstall-extension msjsdiag.vscode-react-native >/dev/null 2>&1 && echo "  uninstall msjsdiag.vscode-react-native"; else echo "  akan menghapus: msjsdiag.vscode-react-native  —  React Native — mobile-mu Flutter"; fi
if [ "$APPLY" = "apply" ]; then code --uninstall-extension octref.vetur >/dev/null 2>&1 && echo "  uninstall octref.vetur"; else echo "  akan menghapus: octref.vetur  —  Vetur = Vue 2; Vue 3 memakai Volar/vue-language-features"; fi
if [ "$APPLY" = "apply" ]; then code --uninstall-extension prisma.prisma >/dev/null 2>&1 && echo "  uninstall prisma.prisma"; else echo "  akan menghapus: prisma.prisma  —  Prisma — kamu pakai PocketBase/Supabase"; fi
if [ "$APPLY" = "apply" ]; then code --uninstall-extension rodrigovallades.es7-react-js-snippets >/dev/null 2>&1 && echo "  uninstall rodrigovallades.es7-react-js-snippets"; else echo "  akan menghapus: rodrigovallades.es7-react-js-snippets  —  snippet React — duplikat"; fi
if [ "$APPLY" = "apply" ]; then code --uninstall-extension sperovita.alpinejs-syntax-highlight >/dev/null 2>&1 && echo "  uninstall sperovita.alpinejs-syntax-highlight"; else echo "  akan menghapus: sperovita.alpinejs-syntax-highlight  —  Alpine.js — tidak dipakai"; fi
if [ "$APPLY" = "apply" ]; then code --uninstall-extension thebarkman.vscode-djaneiro >/dev/null 2>&1 && echo "  uninstall thebarkman.vscode-djaneiro"; else echo "  akan menghapus: thebarkman.vscode-djaneiro  —  .NET — tidak dipakai"; fi
if [ "$APPLY" = "apply" ]; then code --uninstall-extension vscjava.vscode-gradle >/dev/null 2>&1 && echo "  uninstall vscjava.vscode-gradle"; else echo "  akan menghapus: vscjava.vscode-gradle  —  Gradle/Java — tidak ada Java di stack"; fi
if [ "$APPLY" = "apply" ]; then code --uninstall-extension vscodeshift.mui-snippets >/dev/null 2>&1 && echo "  uninstall vscodeshift.mui-snippets"; else echo "  akan menghapus: vscodeshift.mui-snippets  —  MUI — kamu pakai NaiveUI/Tailwind"; fi
if [ "$APPLY" = "apply" ]; then code --uninstall-extension xabikos.javascriptsnippets >/dev/null 2>&1 && echo "  uninstall xabikos.javascriptsnippets"; else echo "  akan menghapus: xabikos.javascriptsnippets  —  paket snippet — tumpang tindih"; fi
if [ "$APPLY" = "apply" ]; then code --uninstall-extension zolardev.js-runner >/dev/null 2>&1 && echo "  uninstall zolardev.js-runner"; else echo "  akan menghapus: zolardev.js-runner  —  redundan dengan code-runner"; fi

if [ "$APPLY" != "apply" ]; then echo ""; echo "Ini baru pratinjau. Jalankan:  ./prune.sh apply"; fi
