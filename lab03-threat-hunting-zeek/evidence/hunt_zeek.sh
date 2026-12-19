#!/bin/bash
# Caza rápida en Zeek (logs JSON)
LOGDIR=/opt/zeek/spool/zeek
echo "== Beaconing: >=20 conexiones mismo origen/destino/puerto =="
jq -r '[.["id.orig_h"], .["id.resp_h"], .["id.resp_p"]] | @tsv' $LOGDIR/conn.log | sort | uniq -c | sort -nr | awk '$1>=20'
echo "== Rafagas DNS: >=20 consultas al mismo dominio padre =="
jq -r 'select(.query != null) | .query' $LOGDIR/dns.log | awk -F. 'NF>=2{print $(NF-1)"."$NF}' | sort | uniq -c | sort -nr | awk '$1>=20'
echo "== Volumen anomalo: orig_bytes > 100000 =="
jq -r 'select((.orig_bytes // 0) > 100000) | [.["id.orig_h"], .["id.resp_h"], .proto, .orig_bytes] | @tsv' $LOGDIR/conn.log
