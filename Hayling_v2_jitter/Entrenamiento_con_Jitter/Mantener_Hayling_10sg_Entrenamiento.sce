# This scenario assumes there is a file "HAYLING", 
# in the default stimuli directory
#
# TODO:  1. Selección de botones de de entrada. Actualmente 4. Deben ser 3.
#		   2. Los audios son de 4000ms (¿muy justo para reajustes de tiempos debido a retrasos del OS o HW?) Probar con medidas reales. 

scenario = "HAYLING FMRI. 10Sg / trial"; 
#scenario_type = fMRI;
scenario_type = fMRI_emulation;

# no_logfile = true;
default_delta_time = 1;   
default_font_size = 1;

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
/****************************************
$DURACION_AUDIO_TAREA = 3500;				# Los audios se han colocado para durar 3500ms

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
$TOTAL_SECS_EXP_1 = '$TOTAL_VOLS_1 * $TR'; ### 		

$TOTAL_VOLS_2 = '$VOLS_TAREA_4'; 		   
$TOTAL_SECS_EXP_2 = '$TOTAL_VOLS_2 * $TR'; ###		

$EsperandoFMRITime = 0;

$CrossColor = "64,64,64";
$CrossSize = 36;

$TextColor = "255,255,255";
$TextSize = 32;
********************************/
############## NOMBRES DE CODIGOS Y FICHEROS
$DUMMY 		= "DUMMY";
$FIN			= "FIN";


$INTRO_01_w = "Usted va a participar en un experimento.\nPresione la barra espaciadora para continuar\n (CONTINUAR)";
$INTRO_02_w = "Colóquese los auriculares.\n (CONTINUAR)";
$INTRO_03_w = "Va a escuchar unas frases a las que le falta la última palabra.\n (CONTINUAR)";
$INTRO_04_w = "Si aparece un marco verde en la pantalla\n debe completarla con la palabra adecuada.\n (CONTINUAR)";
$INTRO_05_g = "'Marco Verde' == De la respuesta esperada\n  (CONTINUAR)";
$INTRO_06_w = "Si aparece un marco rojo\n  debe completarla con una palabra sin relación con la frase\n (CONTINUAR)";
$INTRO_07_r = "'Marco Rojo' == Responda con algo sin relación con la frase\n (CONTINUAR)";
$INTRO_08_w = "Es importante que no repita una respuesta que ya ha dado\n (CONTINUAR)";
$INTRO_09_w = "En cualquier caso debe hacerlo\n respondiendo lo más rápido posible\n (CONTINUAR)";
$INTRO_10_w = "Voy a proponerle unos ejemplos antes de empezar el test\n (CONTINUAR)";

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
TEMPLATE "Hayling_10sg.tem" randomize {
	item 		frase                                           		respCong			respNeut			respIncong     fichero         			colorMarco		condicion				;
	1			"Para hornear el pastel, lo metió en el  ?"				"horno"			"cajón"			"local"			"phrase_E0.wav"			$VERDE			"Solicitado congruente";
	2			"En el cielo, se veía la estela de un  ?"					"avión"			"barco"			"payaso"			"phrase_E1.wav"			$ROJO				"Solicitado incongruente";
	3			"Miró por el telescopio, para mirar las ?"				"estrellas"		"nubes"			"confianzas"	"phrase_E2.wav"			$ROJO				"Solicitado incongruente";
	4			"El elefante, agarró un tronco con su ?"					"trompa"			"colmillo"		"corbata"		"phrase_E3.wav"			$VERDE			"Solicitado congruente";
};
