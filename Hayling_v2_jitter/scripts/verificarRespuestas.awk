#	Se está poniendo como tiempo de No-respuesta, nueve segundos luego de la
# presentación de la frase (sonido), la cual se presenta en el segundo 1 del trial.
BEGIN	{ respuestaLeida = 1;  tiempoAudio=1; opcion1=""; opcion2=""; opcion3="";}
/RESPONSE/ {	
		if ( $3==1 ){
			respuesta=opcion1;
		} else  if ( $3==2 ){
			respuesta=opcion2;
		} else {
			respuesta=opcion3;
		}
		print $1,"RESPUESTA",respuesta;
		
		respuestaLeida = 1;
		}
/PHRASE/ {	if (respuestaLeida == 0)
		{
			
			print tiempoAudio + 90000 ,"RESPUESTA","NC";
		}
		print $1,$2;
		tiempoAudio=$1;
		respuestaLeida = 0;
	}
/PRESENTADO/  {	print $1,$2,$3,$4,$5;
		opcion1 = $3;
		opcion2 = $4;
		opcion3 = $5;
		respuestaLeida = 0;
		}
/SOLICITADO/ {	print $1,$2,$3;
		respuestaLeida = 0;
		}
