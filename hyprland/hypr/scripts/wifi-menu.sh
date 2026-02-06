#!/bin/bash

notify-send "Wi-Fi" "Buscando redes..."

# Configuração do Wofi
WOFI_CMD="wofi --dmenu --prompt 'Escolha o Wi-Fi: ' --width 450 --height 300 --cache-file /dev/null"

# 1. Obtém a lista de SSIDs (limpa e sem duplicatas)
ssids=$(nmcli -t -f SSID device wifi list | grep -v '^$' | sort -u)

# 2. Seleção no Wofi
selected_display=$(echo "$ssids" | sed 's/^/󰤨  /' | $WOFI_CMD)

if [ -z "$selected_display" ]; then
  exit 0
fi

# 3. Recupera o SSID puro
target_ssid=$(echo "$selected_display" | sed 's/^󰤨  //')

# 4. Tenta conectar diretamente (caso a rede já esteja configurada e funcional)
if nmcli device wifi connect "$target_ssid"; then
  notify-send "Wi-Fi" "Conectado com sucesso!"
  exit 0
fi

# 5. Se falhar ou der erro de 'propriedade faltando', pedimos a senha
password=$(wofi --dmenu --prompt "Senha para $target_ssid: " --password --cache-file /dev/null)

if [ -n "$password" ]; then
  # --- O PULO DO GATO ---
  # Removemos o perfil antigo que está gerando o erro de 'key-mgmt'
  nmcli connection delete "$target_ssid" >/dev/null 2>&1

  # Tenta criar uma conexão do zero
  if nmcli device wifi connect "$target_ssid" password "$password"; then
    notify-send "Wi-Fi" "Conectado à rede $target_ssid"
  else
    notify-send "Wi-Fi" "Erro: Verifique a senha ou sinal." -u critical
  fi
fi
