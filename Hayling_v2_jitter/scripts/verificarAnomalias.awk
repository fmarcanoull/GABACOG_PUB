BEGIN	{ respuestaValida = 1;  escribirRespuesta = 0; }
/SONIDO/ {
			print $1,$2,$3,$4
			escribirRespuesta = 0;
			respuestaValida = 1;
		  }
/SOLICITADO/ {
				print $1,$2,$3
				escribirRespuesta = 0;
			 }
/PRESENTADO/ {
				print $1,$2,$3,$4,$5;
				if (respuestaValida > 0){
					escribirRespuesta = 1;
				} else {
					escribirRespuesta = 0;
				}
			  }
/RESPUESTA/ { if (escribirRespuesta > 0){
					print $1,$2,$3
					respuestaValida = 1;
			   } else {
					print $1,$2,"INVALIDA"
					respuestaValida = 0;
			   }
			   escribirRespuesta = 0;
			}
