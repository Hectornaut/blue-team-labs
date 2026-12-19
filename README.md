# Blue Team Labs

Laboratorios prácticos de **Blue Team / Purple Team** sobre un SOC casero construido con **Wazuh, Suricata y Zeek**. En cada lab lanzo ataques controlados desde una VM Kali contra mi propia VM Ubuntu y documento cómo se detectan, se investigan y se responden, como lo haría un analista SOC.

Este repositorio continúa mi proyecto SOC: [soc-wazuh-suricata-zeek](https://github.com/Hectornaut/soc-wazuh-suricata-zeek).

> Todos los ataques se hicieron **solo contra mis propias máquinas virtuales**, en un entorno aislado de laboratorio.

## Entorno

| Componente | Detalle |
|---|---|
| VM Ubuntu (víctima + SOC) | Wazuh, Suricata y Zeek |
| VM Kali Linux (atacante) | nmap, Hydra, curl, dig, ping |
| Virtualización | VMware |

## Labs

| # | Lab | Nivel | Habilidad | Estado | Reporte |
|---|---|---|---|---|---|
| 1 | Del ataque a la alerta: triage y reporte de incidente | Básico | Analista SOC N1 | Completado | [Informe](lab01-ataque-a-alerta/docs/Informe-Incidente-Lab1.pdf) |
| 2 | Endpoint con Wazuh: FIM, auditd y Active Response | Básico-medio | Monitoreo y respuesta | Completado | [Reporte](lab02-wazuh-fim-active-response/docs/Lab2_Reporte.pdf) |
| 3 | Threat hunting con logs de Zeek | Medio | Caza de amenazas | Completado | [Reporte](lab03-threat-hunting-zeek/docs/Lab3_Reporte.pdf) |
| 4 | Análisis de PCAPs de malware real | Medio | Análisis de tráfico | Pendiente | - |
| 5 | Ingeniería de detección con MITRE ATT&CK | Medio-alto | Detection engineering | Pendiente | - |

## Resumen de cada lab

### Lab 1: Del ataque a la alerta
Lancé tres ataques desde Kali (escaneo de puertos con nmap, fuerza bruta SSH con Hydra y un túnel DNS simulado) y seguí el rastro de cada uno en Wazuh, Suricata y Zeek. Armé una línea de tiempo, una lista de IOCs y clasifiqué verdaderos y falsos positivos. La fuerza bruta exitosa generó una alerta de nivel 12 en Wazuh (regla de correlación 40112).

### Lab 2: Endpoint con Wazuh
Configuré File Integrity Monitoring en tiempo real (reglas 554 y 550), auditoría de `/etc/passwd` con auditd y Active Response para bloquear con `firewall-drop` a un atacante de fuerza bruta SSH (regla 5763) durante 180 segundos. Documenté que auditd registró los eventos pero Wazuh no generó alerta para la etiqueta personalizada `passwd_changes`, y lo dejé como mejora para el Lab 5.

### Lab 3: Threat hunting con Zeek
Cacé tres comportamientos anómalos directamente en los logs JSON de Zeek con `jq`, sin mirar ninguna alerta: beaconing (30 conexiones regulares), ráfaga DNS tipo túnel (150 conexiones a un dominio inexistente) y volumen anómalo (280000 bytes por ICMP). Convertí las consultas en el script [`hunt_zeek.sh`](lab03-threat-hunting-zeek/evidence/hunt_zeek.sh).

## Estructura del repositorio

```
blue-team-labs/
  README.md
  lab01-ataque-a-alerta/
    docs/
  lab02-wazuh-fim-active-response/
    docs/
  lab03-threat-hunting-zeek/
    docs/
    evidence/
  lab04-analisis-pcap/              (próximamente)
  lab05-deteccion-mitre/            (próximamente)
```

## Habilidades que demuestra

- Triage de alertas y redacción de reportes de incidente
- Correlación de eventos entre Wazuh, Suricata y Zeek
- File Integrity Monitoring, auditd y respuesta automática con Active Response
- Threat hunting basado en hipótesis con `jq`, `sort`, `uniq` y `awk`
- Mapeo a MITRE ATT&CK (T1136, T1110) y escritura de scripts de detección

## Autor

**Héctor Naut** — estudiante de Ciberseguridad en PUCMM, enfocado en Blue Team / SOC.
GitHub: [@Hectornaut](https://github.com/Hectornaut)
