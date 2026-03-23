# This scenario assumes there is a file "HAYLING", 
# in the default stimuli directory
# 

scenario = "HAYLING ENTRENAMIENTO. 10Sg / trial"; 
#scenario_type = fMRI;
scenario_type = fMRI_emulation;

# no_logfile = true;
default_delta_time = 1;   
default_font_size = 1;
default_formatted_text = true;


### El TR se deberá ajustar a la rapidez de muestreo para el experimento 
### Recordar que para MRS, los tiempos de relajación son generalmente más
### largos que los necesitados para fMRI
$TR = 2000;
$NUMERO_TR_POR_TRIAL = 5;
$TIEMPO_TOTAL_TRIAL_ms = '$NUMERO_TR_POR_TRIAL * $TR - 200'; ### Debe ser un poco menor a 10000 ms para que termine un poco antes del próximo pulso
scan_period = $TR;   

# slices(no se hara sino con volumenes, no con slices)
pulses_per_scan = 1;
pulse_code = 30; 

active_buttons = 4;
button_codes = 1, 2, 3, 4;


$DummyTime = 0;			   				# Los Dummies no emiten pulsos de volumen. 

$ImageWidth = 800;
$ImageHeight = 600;

$DURACION_AUDIO_TAREA = 4000;				# Los audios se han colocado para durar 4000ms

$DELTA_TIME_INTRODUCCION_EXP_1 = $DummyTime;
$DELTA_TIME_INTRODUCCION_EXP_2 = $DummyTime;

# NUMERO DE VOLUMENES ASIGNADO PARA EJECUTAR TAREA 1.  
$VOLS_TAREA_1 = 40;
$TIEMPO_TAREA_1 = '$VOLS_TAREA_1 * $TR';
$DELTA_TIME_TAREA_1 = $DummyTime;

# NUMERO DE VOLUMENES ASIGNADO PARA EJECUTAR TAREA 2.
$VOLS_TAREA_2 = 40;
$TIEMPO_TAREA_2 = '$VOLS_TAREA_2 * $TR';
$DELTA_TIME_TAREA_2 = '$TIEMPO_TAREA_1 - $DURACION_AUDIO_TAREA';

# NUMERO DE VOLUMENES ASIGNADO PARA EJECUTAR TAREA 3.
$VOLS_TAREA_3 = 40;
$TIEMPO_TAREA_3 = '$VOLS_TAREA_3 * $TR';
$DELTA_TIME_TAREA_3 = '$TIEMPO_TAREA_2 - $DURACION_AUDIO_TAREA';

# NUMERO DE VOLUMENES ASIGNADO PARA EJECUTAR TAREA 4, EN SEGUNDOS.
$VOLS_TAREA_4 = 120;
$TIEMPO_TAREA_4 = '$VOLS_TAREA_4 * $TR';
$DELTA_TIME_TAREA_4 = $DummyTime;

$DELTA_TIME_FIN_EXP_1 = '$TIEMPO_TAREA_3  - $DURACION_AUDIO_TAREA';
$DELTA_TIME_FIN_EXP_2 = '$TIEMPO_TAREA_4 -  $DURACION_AUDIO_TAREA';


$TOTAL_VOLS_1 = '$VOLS_TAREA_1 + $VOLS_TAREA_2 + $VOLS_TAREA_3'; 		   
$TOTAL_SECS_EXP_1 = '$TOTAL_VOLS_1 * $TR'; ### 4 MIN		

$TOTAL_VOLS_2 = '$VOLS_TAREA_4'; 		   
$TOTAL_SECS_EXP_2 = '$TOTAL_VOLS_2 * $TR'; ### 4 MIN		

$EsperandoFMRITime = 0;

$CrossColor = "64,64,64";
$CrossSize = 36;

$TextColor = "255,255,255";
$TextSize = 32;

############## NOMBRES DE CODIGOS Y FICHEROS
$DUMMY 		= "DUMMY";
$FIN			= "FIN";


$NEGRO 	= "0,0,0";
$BLANCO 	= "255,255,255";
$VERDE 	= "0,128,0";
$ROJO 	= "255,0,0";


begin;

picture {} default;
picture {} Pantalla_Oscura;


trial{
	picture{
		background_color=0,0,0;
		text{
			caption="ESPERANDO PRIMER PULSO fMRI";
			font_size=40;
		};
		x=0;y=0;
	};
	time=0;
	code = "EsperandoPulsoFMRI";
}esperando_fmri_texto;

$PULSO_NUMERO = 1;

################################ PROGRAMA ########################################### 

trial esperando_fmri_texto;

TEMPLATE "HaylingInstrucciones.tem"  {
	codigo	fichero  texto;
	"I1"		"Parr_Inst_01.wav"	"Vas a participar en un experimento de lenguaje en el que se registrará tu actividad\n cerebral mediante resonancia magnética. Ahora vas a hacer una prueba en este\n simulador para que comprendas la tarea a realizar.\n";
	"I2"		"Parr_Inst_02.wav"	"Vas a escuchar unas frases a las que les falta la última palabra.\n Luego como continuación de cada frase, aparecerán 3 palabras en pantalla y debes\n elegir una de ellas pulsando una de las 3 teclas correspondientes.\n";
	"I3"		"Parr_Inst_03.wav"	"¡Muy importante!:\n - Cuando las 3 palabras aparezcan rodeadas de un marco <font color='0,255,0'>VERDE</font>, debes elegir la\n palabra más apropiada para completar la frase.\n - Cuando las 3 palabras aparezcan rodeadas de un marco <font color='255,0,0'>ROJO</font>, debes elegir la\n palabra que tenga menos relación para completar la frase.\n";
	"I4"		"Parr_Inst_04.wav"	"Veamos algunos ejemplos. Recuerda: \n - Si las tres opciones están rodeadas de marco <font color='0,255,0'>VERDE</font>, elige la palabra más \n apropiada para completar la frase.\n - Si las tres opciones están rodeadas de marco <font color='255,0,0'>ROJO</font>, elige la palabra que tenga\n menos relación para completar la frase.\n";
	"I5"		"Parr_Inst_05.wav"	"Procura responder lo más rápido posible pero siguiendo en cada caso la indicación\n del color del marco. Si te equivocas en la respuesta no te preocupes. Es mejor que no \n intentes dar una nueva respuesta.\n\n Empecemos ahora:\n\n";
};

trial { picture {};};

TEMPLATE "HaylingEntrenamiento.tem" randomize {
	item 		frase                                           		respCong			respNeut			respIncong     fichero         			colorMarco		condicion				;
	1			"Para hornear el pastel, lo metió en el   ?"				"horno"			"cajón"			"local"			"phrase_00.wav"			$VERDE			"Solicitado congruente";
	2			"En el cielo se veía la estela de un  ?"					"avión"			"barco"			"payaso"			"phrase_01.wav"			$ROJO				"Solicitado incongruente";
	3			"Miró por el telescopio para ver las   ?"					"estrellas"		"nubes"			"confianzas"	"phrase_02.wav"			$ROJO				"Solicitado incongruente";
	4			"El elefante agarró un tronco con su   ?"					"trompa"			"colmillo"		"corbata"		"phrase_03.wav"			$VERDE			"Solicitado congruente";
	5			"Observó al gato cazando un   ?"								"ratón"			"lagarto"		"arbusto"		"phrase_04.wav"			$ROJO				"Solicitado incongruente";
	6			"El niño se calzó sus nuevos  ?"								"zapatos"		"guantes"		"helados"		"phrase_05.wav"			$VERDE			"Solicitado congruente";
	7			"Metió la ropa sucia en la  ?"								"lavadora"		"fuente"			"actriz"			"phrase_06.wav"			$ROJO				"Solicitado incongruente";
	8			"El sastre cortó la tela con la  ?"							"tijera"			"chaqueta"		"memoria"		"phrase_07.wav"			$VERDE			"Solicitado congruente";
};

TEMPLATE "HaylingInstrucciones.tem"  {
	codigo	fichero  texto;
	"I6"		"Parr_Inst_06.wav"	"Muchas gracias. Ahora el experimentador te acompañará al equipo de resonancia, y \n harás una tarea semejante a la que has hecho ahora.\n Por favor, sigue en todo momento las instrucciones del experimentador.\n";
};