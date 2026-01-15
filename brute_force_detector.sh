#!/bin/bash

# Arquivo log a ser monitorado
LOG_FILE="auth_mock.log"
THRESHOLD=3

# Verificar se o arquivo de log existe
if [ ! -f "$LOG_FILE" ]; then
    touch "$LOG_FILE"
fi

echo "------------ Monitor de Autenticação Iniciado ------------"
echo "Monitorando o arquivo de log: $LOG_FILE"

# Usar o comando tail para monitorar o arquivo de log em tempo real
tail -F "$LOG_FILE" | while read -r LINE; 
do
    # Verificar se a linha contém uma tentativa de login falhada
    if echo "$LINE" | grep -q "Failed password"; then
        # Extrair o endereço IP da linha do log
        IP=$(echo "$LINE" | awk '{for(i=1;i<=NF;i++) if($i ~ /^[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+$/) print $i}')

        echo "[$(date)] Tentativa de login falhada detectada do IP: $IP"
        
        # Contar o número de tentativas falhadas do mesmo IP nas últimas 10 linhas
        ATTEMPTS=$(tail -n 10 "$LOG_FILE" | grep "Failed password" | grep "$IP" | wc -l)
        
        # Se o número de tentativas exceder o limite, bloquear o IP
        if [ "$ATTEMPTS" -ge "$THRESHOLD" ]; then
            echo "[$(date)] Alerta: Múltiplas tentativas de login falhadas detectadas do IP $IP."
            echo "[$(date)] O $IP teve $ATTEMPTS tentativas falhadas."
        fi
    fi
done