## 🛡️ Detector de Ataques de Força Bruta (Bash)
Descrição
Este projeto é um HIDS (Sistema de Detecção de Intrusão de Host) simplificado, desenvolvido em script Bash. Ele foi projetado para monitorar logs de autenticação do sistema em tempo real e identificar tentativas de ataques de força bruta (Brute Force) via SSH.

O script analisa o arquivo de log, extrai o endereço IP do atacante utilizando Expressões Regulares (Regex) e correlaciona múltiplas falhas em uma janela de eventos para disparar alertas de segurança.

### Funcionalidades Principais

- Análise em Tempo Real: Utiliza o comando tail -F para monitoramento contínuo, mesmo que o arquivo de log seja rotacionado.
- Extração de IP com Regex: Implementa lógica avançada de awk para isolar endereços IPv4 de forma precisa.
- Correlação de Eventos: Verifica o histórico recente de falhas por IP para evitar falsos positivos e focar em ameaças reais.
- Alertas no Terminal: Exibe alertas com data e hora assim que o limite (threshold) de tentativas é atingido.

### Como Funciona

1. O script "escuta" o arquivo de log definido (ex: auth_mock.log).
2. Sempre que a string "Failed password" é detectada, o IP de origem é extraído.
3. O script verifica as últimas 10 linhas do log para contar quantas vezes aquele IP falhou.
4. Se o número de falhas for igual ou maior que 3 (limite configurado), um alerta crítico é exibido no console.

### Pré-requisitos

- Ambiente Linux/Unix (Kali Linux, Ubuntu, WSL no Windows).
- Ferramentas padrão de terminal: grep, awk, tail, wc.

### Como Executar
1. Clone o repositório:
```
git clone https://github.com/seu-usuario/brute-force-detector.git
cd brute-force-detector
```

2. Dê permissão de execução ao script:
```
chmod +x brute_force_detector.sh
```

3. Inicie o monitor:
```
./brute_force_detector.sh
```

### Simulação de Teste
Para testar o funcionamento sem precisar de um ataque real, abra um segundo terminal e execute o seguinte comando para injetar uma falha no log:
```
echo "Jan 14 22:00:00 server sshd: Failed password for root from 1.1.1.1" >> auth_mock.log
```
(Repita o comando 3 vezes para ver o alerta ser disparado).
