# GCOG_ERM20230724-Hayling_10sg_v3-20230724-161031-SFEWU.log
# GCOG_JRG20230725-Hayling_10sg_v3-20230725-164839-BZKZO.log
# GCOG_MLM20230724-Hayling_10sg_v3-20230724-152914-NAUPU.log
ficheroLog=$1
#ficheroLog='GCOG_ERM20230724-Hayling_10sg_v3-20230724-161031-SFEWU.log'
#ficheroLog='test.log'
ficheroTemporal="$(mktemp)"
ficheroTemporal2="$(mktemp)"
ficheroTemporal3="$(mktemp)"
grep "Presentado\|phrase\|Response\|Solicitado" < $ficheroLog > $ficheroTemporal
tr a-z A-Z < $ficheroTemporal > $ficheroTemporal2
cat $ficheroTemporal2 > $ficheroTemporal
awk -f extraerTiempos.awk $ficheroTemporal > $ficheroTemporal2
awk -f verificarRespuestas.awk $ficheroTemporal2 > $ficheroTemporal
awk -f formatearTrial.awk $ficheroTemporal > $ficheroTemporal2
awk -f verificarAnomalias.awk $ficheroTemporal2 > $ficheroTemporal3
awk -v OFS=';' -f obtenerTablaDeCondiciones.awk $ficheroTemporal3
rm $ficheroTemporal
rm $ficheroTemporal2
rm $ficheroTemporal3
