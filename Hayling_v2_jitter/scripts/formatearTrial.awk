# Se está tomando la convención de Senso para trials desde el número 50 en adelante.
# El primer trial es el cero.
# Ver excel de frases provistas por Manuel de Vega.
BEGIN	{palabraEncontrada=0;}
/PHRASE/{
	numeroTrial=substr($2,8,2);
	if (numeroTrial  < 40){
		tipoEstimulo="ACC"
	} else {
		tipoEstimulo="SENSO"
	}

	print $1,"SONIDO_TRIAL " numeroTrial , tipoEstimulo
	next
}
/./ { print $0 } 
