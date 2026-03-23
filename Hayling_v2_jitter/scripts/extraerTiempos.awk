# script para filtrar contenido del log script para filtrar contenido del log 
/RESPONSE/ {print $5,$3,$4}
/PHRASE/ {print $5,$4}
/PRESENTADO/ {print $8, substr($4,1,length($4)-1),substr($5,1,length($5)-1),substr($6,1,length($6)-1),$7}
/SOLICITADO/ {print $6,$4,$5}
