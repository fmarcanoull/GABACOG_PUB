#
#	El tiempo de inicio del trial (SG) es el tiempo del sonido - 1 segundo.
#
function resetValores(){
	SC_RC=valorIndefinido;	
	SC_RN=valorIndefinido;
	SC_RI=valorIndefinido;
	SC_NR=valorIndefinido;
	SI_RC=valorIndefinido;
	SI_RN=valorIndefinido;
	SI_RI=valorIndefinido;
	SI_NR=valorIndefinido;
	TxSC_RC=valorIndefinido;	
	TxSC_RN=valorIndefinido;
	TxSC_RI=valorIndefinido;
	TxSC_NR=valorIndefinido;
	TxSI_RC=valorIndefinido;
	TxSI_RN=valorIndefinido;
	TxSI_RI=valorIndefinido;
	TxSI_NR=valorIndefinido;
	MOMENTO_PRESENTACION_TEXTO="NaN";
	#### MOMENTO_RESPUESTA_DESDE_INICIO="NaN";
	#### MOMENTO_RESPUESTA_EN_TRIAL="NaN";
}
function imprimirValores(){
	ITEM=ITEM + 1;
	if (valorSolicitado==valorCongruente) {	
		if (valorRespondido==valorInvalido)  {
			ANOMALIA=1;	
			resetValores();	
		} else if (valorSolicitado==valorRespondido) {
			SC_RC=1;	
			TxSC_RC=MOMENTO_PRESENTACION_TEXTO;     
		} else if (valorRespondido==valorNeutro) {
			SC_RN=1;	
			TxSC_RN=MOMENTO_PRESENTACION_TEXTO;     
		} else if (valorRespondido==valorIncongruente)  {
			SC_RI=1;	
			TxSC_RI=MOMENTO_PRESENTACION_TEXTO;     
		} else  {
			SC_NR=1;	
			TxSC_NR=MOMENTO_PRESENTACION_TEXTO;     
		}
	} else {
		if (valorRespondido==valorInvalido)  {
			ANOMALIA=1;
			resetValores();					
		} else if (valorSolicitado==valorRespondido) {
			SI_RI=1;	
			TxSI_RI=MOMENTO_PRESENTACION_TEXTO;     
		} else if (valorRespondido==valorNeutro) {
			SI_RN=1;	
			TxSI_RN=MOMENTO_PRESENTACION_TEXTO;     
		} else if (valorRespondido==valorCongruente)  {
			SI_RC=1;	
			TxSI_RC=MOMENTO_PRESENTACION_TEXTO;     
		} else {
			SI_NR=1;	
			TxSI_NR=MOMENTO_PRESENTACION_TEXTO;    
		}
	}
	print ITEM, SG, TRIAL, TIPO_ESTIMULO, TIPO_ESTIMULO_BINARIO, ANOMALIA,SC_RC, SC_RN, SC_RI, SC_NR, SI_RC, SI_RN, SI_RI, SI_NR,MOMENTO_PRESENTACION_TEXTO,MOMENTO_RESPUESTA_DESDE_INICIO,MOMENTO_RESPUESTA_EN_TRIAL, TxSC_RC, TxSC_RN, TxSC_RI, TxSC_NR, TxSI_RC, TxSI_RN, TxSI_RI, TxSI_NR

}

function verificarRespuestaAnterior(){
	if(respuestaAnterior){
		imprimirValores();
	}
	respuestaAnterior = 0;
}

BEGIN {
	esPrimeraVez = 1;
	SG=0;
	TRIAL=0;
	TIPO_ESTIMULO="";
	TIPO_ESTIMULO_BINARIO=0;
	ITEM=0;
	valorIndefinido = "NaN";
	ANOMALIA="NaN";
    respuestaAnterior = 0;
		
	MOMENTO_RESPUESTA_EN_TRIAL=valorIndefinido;
	MOMENTO_RESPUESTA_DESDE_INICIO=valorIndefinido;
	MOMENTO_PRESENTACION_TEXTO=0;	
	TIEMPO_PRIMER_REGISTRO=-1;
	TIEMPO_INICIO_TRIAL=-1;
	valorSolicitado=valorIndefinido;
	valorRespondido=valorIndefinido;
	valorNeutro="NEUTRO";
	valorIncongruente="INCONGRUENTE";
	valorCongruente="CONGRUENTE";
	valorInvalido="INVALIDA";
	valorTipoEstimuloSenso="SENSO";

		
	print "#", "Comienzo TRIAL", "TRIAL", "TIPO", "TIPO_BIN", "ANOMALIA","SC_RC", "SC_RN", "SC_RI", "SC_NR", "SI_RC", "SI_RN", "SI_RI", "SI_NR", "T_OPCIONES", "T_RESP", "T_RESP_TRIAL", "TxSC_RC", "TxSC_RN", "TxSC_RI", "TxSC_NR", "TxSI_RC", "TxSI_RN", "TxSI_RI", "TxSI_NR" 

}

/SONIDO/ {
	##### Imprime la informacion previa, siempre que no sea la primera vez
	if (!esPrimeraVez) {
		imprimirValores();
	}
	esPrimeraVez = 0;
	
	##### Luego sigue con su proceso habitual
	ANOMALIA=0;
	SC_RC=0;	
	SC_RN=0;
	SC_RI=0;
	SC_NR=0;
	SI_RC=0;
	SI_RN=0;
	SI_RI=0;
	SI_NR=0;
	TxSC_RC=0;	
	TxSC_RN=0;
	TxSC_RI=0;
	TxSC_NR=0;
	TxSI_RC=0;
	TxSI_RN=0;
	TxSI_RI=0;
	TxSI_NR=0;
	valorRespondido=valorIndefinido;
	valorSolicitado=valorIndefinido;
	MOMENTO_RESPUESTA_EN_TRIAL=valorIndefinido;
	MOMENTO_RESPUESTA_DESDE_INICIO=valorIndefinido;
	respuestaAnterior = 0;

	TIEMPO_INICIO_TRIAL=$1-10000;
	if (TIEMPO_PRIMER_REGISTRO < 0)
	{
		TIEMPO_PRIMER_REGISTRO=TIEMPO_INICIO_TRIAL;
	}
	SG= TIEMPO_INICIO_TRIAL - TIEMPO_PRIMER_REGISTRO; 
	TRIAL=$3;
	TIPO_ESTIMULO=$4;
	if(TIPO_ESTIMULO==valorTipoEstimuloSenso){
		TIPO_ESTIMULO_BINARIO=1;
	} else {
		TIPO_ESTIMULO_BINARIO=0;
	}
      }
/SOLICITADO/ {
	verificarRespuestaAnterior();
	valorSolicitado=$3;
	}
/PRESENTADO/ {
	verificarRespuestaAnterior();
	MOMENTO_PRESENTACION_TEXTO=$1 - TIEMPO_PRIMER_REGISTRO;	
	}
/RESPUESTA/ {
	verificarRespuestaAnterior();
	respuestaAnterior = 1;

	valorRespondido=$3;
	MOMENTO_RESPUESTA_DESDE_INICIO=$1 - TIEMPO_PRIMER_REGISTRO;
	MOMENTO_RESPUESTA_EN_TRIAL=MOMENTO_RESPUESTA_DESDE_INICIO - SG;
}

END {
	SG= TIEMPO_INICIO_TRIAL - TIEMPO_PRIMER_REGISTRO; 
	if (!esPrimeraVez) {
		imprimirValores();
	}
}
