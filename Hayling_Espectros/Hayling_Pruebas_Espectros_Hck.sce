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
#$TIEMPO_TOTAL_TRIAL_ms = '$NUMERO_TR_POR_TRIAL * $TR - 200'; ### Debe ser un poco menor a 10000 ms para que termine un poco antes del próximo pulso
$TIEMPO_TOTAL_TRIAL_ms = '$NUMERO_TR_POR_TRIAL * $TR'; 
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
#trial{
#	trial_mri_pulse = $PULSO_NUMERO;
#};

TEMPLATE "Hayling_10sg_Pruebas_Espectros_Hck.tem"  {
	item 		frase                                           		respCong			respNeut			respIncong     fichero         			colorMarco		condicion				;
	41			"Hay un edredón grueso sobre la  ?"							"cama"			"mesa"			"pala"			"phrase_40.wav"			$VERDE			"Solicitado congruente";
	42			"La niña guapa se miró en el  ?"								"espejo"			"cristal"		"tejado"			"phrase_41.wav"			$VERDE			"Solicitado congruente";
	104			"Para protegerse de la lluvia, abrió el  ?"				"paraguas"		"periódico"		"abogado"		"phrase_03.wav"			$ROJO				"Solicitado incongruente";
	43			"Los fuegos artificiales iluminaban el  ?"				"cielo"			"parque"			"arroz"			"phrase_42.wav"			$VERDE			"Solicitado congruente";
	44			"El científico observó las bacterias por el  ?"			"microscopio"	"algoritmo"		"paracaídas"	"phrase_43.wav"			$VERDE			"Solicitado congruente";
	45			"El estudiante escuchó la explicación del  ?"			"profesor"		"ayudante"		"platillo"		"phrase_44.wav"			$VERDE			"Solicitado congruente";
	46			"Le rodeaba la nieve y sintió mucho  ?"					"frío"			"calor"			"pienso"			"phrase_45.wav"			$VERDE			"Solicitado congruente";
	47			"Estaba en el mar y vio la aleta de un  ?"				"tiburón"		"bacalao"		"tranvía"		"phrase_46.wav"			$VERDE			"Solicitado congruente";
	48			"Vio la lava saliendo del crater del  ?"					"volcán"			"médano"			"mantel"			"phrase_47.wav"			$VERDE			"Solicitado congruente";
	49			"En el bosque, se oía el canto de los  ?"					"pájaros"		"ratones"		"zapatos"		"phrase_48.wav"			$VERDE			"Solicitado congruente";
	105			"Para hacer la ensalada, cortó lechuga y  ?"				"tomate"			"aceite"			"sorteo"			"phrase_04.wav"			$ROJO				"Solicitado incongruente";
	50			"En la granja, se escuchó el ladrido de los  ?"			"perros"			"gatos"			"cables"			"phrase_49.wav"			$VERDE			"Solicitado congruente";
	51			"Vio un relámpago y escuchó el  ?"							"trueno"			"rayo"			"sabor"			"phrase_50.wav"			$VERDE			"Solicitado congruente";
	52			"Se despertó a la mañana con el canto del  ?"			"gallo"			"grillo"			"clavo"			"phrase_51.wav"			$VERDE			"Solicitado congruente";
	53			"Ella miraba la calle a través de la  ?"					"ventana"		"cortina"		"televisión"	"phrase_52.wav"			$VERDE			"Solicitado congruente";
	54			"El tacto de la seda es muy  ?"								"suave"			"áspera"			"líquida"		"phrase_53.wav"			$VERDE			"Solicitado congruente";
	55			"La niña se durmió porque tenía  ?"							"sueño"			"calor"			"canto"			"phrase_54.wav"			$VERDE			"Solicitado congruente";
	56			"La enamorada, olió la rosa de color  ?"					"rojo"			"azul"			"taza"			"phrase_55.wav"			$VERDE			"Solicitado congruente";
	57			"Junto al estanque, se oía el croar de las  ?"			"ranas"			"algas"			"mantas"			"phrase_56.wav"			$VERDE			"Solicitado congruente";
	58			"En el cumpleaños, probé una porción de  ?"				"tarta"			"crema"			"clavo"			"phrase_57.wav"			$VERDE			"Solicitado congruente";
	59			"El oso saboreó la dulce y pegajosa  ?"					"miel"			"flor"			"hoz"				"phrase_58.wav"			$VERDE			"Solicitado congruente";
	60			"La modelo, miró su reflejo en el  ?"						"espejo"			"camarín"		"camilla"		"phrase_59.wav"			$VERDE			"Solicitado congruente";
	106			"Se sonó la nariz para quitarse los  ?"					"mocos"			"virus"			"juegos"			"phrase_05.wav"			$ROJO				"Solicitado incongruente";
	107			"En la biblioteca, el estudiante hojeó un  ?"			"libro"			"mapa"			"volcán"			"phrase_06.wav"			$ROJO				"Solicitado incongruente";
	61			"En la puerta de la calle sonó el  ?"						"timbre"			"reloj"			"dorado"			"phrase_60.wav"			$ROJO				"Solicitado incongruente";
	62			"El paraguas está mojado después de la  ?"				"lluvia"			"nieve"			"tarta"			"phrase_61.wav"			$ROJO				"Solicitado incongruente";
	63			"El bebé tenía hambre y se tomó el  ?"						"biberón"		"botellón"		"tímido"			"phrase_62.wav"			$ROJO				"Solicitado incongruente";
	64			"El potaje estaba soso, pues le faltaba  ?"				"sal"				"cal"				"sol"				"phrase_63.wav"			$ROJO				"Solicitado incongruente";
	65			"La llave quedó atascada en la  ?"							"cerradura"		"rendija"		"botella"		"phrase_64.wav"			$ROJO				"Solicitado incongruente";
	66			"En la playa, el sol calentó la  ?"							"arena"			"sombra"			"cartera"		"phrase_65.wav"			$ROJO				"Solicitado incongruente";
	67			"El cielo estaba soleado, pues no había ni una  ?"		"nube"			"lluvia"			"pesa"			"phrase_66.wav"			$ROJO				"Solicitado incongruente";
	68			"Escuchó los maullidos del  ?"								"gato"			"perro"			"pico"			"phrase_67.wav"			$ROJO				"Solicitado incongruente";
	69			"Caen las hojas secas, pues ya llegó el  ?"				"otoño"			"verano"			"sabor"			"phrase_68.wav"			$ROJO				"Solicitado incongruente";
	70			"El coche rugía al encender su  ?"							"motor"			"turbo"			"grano"			"phrase_69.wav"			$ROJO				"Solicitado incongruente";
	132			"El arquero tensó la flecha con el  ?"						"arco"			"bala"			"lupa"			"phrase_31.wav"			$VERDE			"Solicitado congruente";
	71			"El catador, disfrutó el aroma del  ?"						"vino"			"agua"			"pelo"			"phrase_70.wav"			$ROJO				"Solicitado incongruente";
	72			"En el anillo, resplandecía un enorme  ?"					"diamante"		"granate"		"coyote"			"phrase_71.wav"			$ROJO				"Solicitado incongruente";
	73			"La música del vecino suena a todo  ?"						"volumen"		"tamaño"			"sobrino"		"phrase_72.wav"			$ROJO				"Solicitado incongruente";
	74			"Estaba en el cine para ver una  ?"							"película"		"pantalla"		"decisión"		"phrase_73.wav"			$ROJO				"Solicitado incongruente";
	75			"El científico entendió la solución del  ?"				"problema"		"complejo"		"cangrejo"		"phrase_74.wav"			$ROJO				"Solicitado incongruente";
	131			"El gladiador, se protegió con el  ?"						"escudo"			"espada"			"lámpara"		"phrase_30.wav"			$VERDE			"Solicitado congruente";
	76			"Vio las joyas en el escaparate de la  ?"					"joyería"		"pescadería"	"impresora"		"phrase_75.wav"			$ROJO				"Solicitado incongruente";
	77			"En el acantilado, escuchó las olas del  ?"				"mar"				"lago"			"establo"		"phrase_76.wav"			$ROJO				"Solicitado incongruente";
	78			"Vio un tren acercarse a la  ?"								"estación"		"guagua"			"chimenea"		"phrase_77.wav"			$ROJO				"Solicitado incongruente";
	79			"Los huevos del pájaro están en el  ?"						"nido"			"corral"			"camión"			"phrase_78.wav"			$ROJO				"Solicitado incongruente";
	130			"El golfista, golpeó la pelota con el  ?"					"palo"			"bola"			"tapa"			"phrase_29.wav"			$VERDE			"Solicitado congruente";
	80			"En la torre de la iglesia sonó la  ?"						"campana"		"misa"			"trampa"			"phrase_79.wav"			$ROJO				"Solicitado incongruente";
	133			"En su cumpleaños, el niño sopló las  ?"					"velas"			"tartas"			"piedras"		"phrase_32.wav"			$VERDE			"Solicitado congruente";
	1			"El manitas, clavó el clavo con el  ?"						"martillo"		"golpe"			"museo"			"phrase_00.wav"			$VERDE			"Solicitado congruente";
	2			"El granjero, estuvo ordeñando a la  ?"					"vaca"			"leche"			"roca"			"phrase_01.wav"			$VERDE			"Solicitado congruente";
	3			"La mujer, usó sacacorchos para abrir la  ?"				"botella"		"vasija"			"hierba"			"phrase_02.wav"			$VERDE			"Solicitado congruente";
	4			"Para protegerse de la lluvia, abrió el  ?"				"paraguas"		"periódico"		"abogado"		"phrase_03.wav"			$VERDE			"Solicitado congruente";
	143			"Los fuegos artificiales iluminaban el  ?"				"cielo"			"parque"			"arroz"			"phrase_42.wav"			$ROJO				"Solicitado incongruente";
	5			"Para hacer la ensalada, cortó lechuga y  ?"				"tomate"			"aceite"			"sorteo"			"phrase_04.wav"			$VERDE			"Solicitado congruente";
	6			"Se sonó la nariz para quitarse los  ?"					"mocos"			"virus"			"juegos"			"phrase_05.wav"			$VERDE			"Solicitado congruente";
	7			"En la biblioteca, el estudiante hojeó un  ?"			"libro"			"mapa"			"volcán"			"phrase_06.wav"			$VERDE			"Solicitado congruente";
	8			"Para prevenir las caries, se cepilló los  ?"			"dientes"		"labios"			"valles"			"phrase_07.wav"			$VERDE			"Solicitado congruente";
	9			"La niña come la sopa con la  ?"								"cuchara"		"salsa"			"tormenta"		"phrase_08.wav"			$VERDE			"Solicitado congruente";
	10			"Fue al cajero automático a retirar  ?"					"dinero"			"cartera"		"tintero"		"phrase_09.wav"			$VERDE			"Solicitado congruente";
	11			"El fumador, encendió un  ?"									"cigarrillo"	"tabaco"			"ganado"			"phrase_10.wav"			$VERDE			"Solicitado congruente";
	144			"El científico observó las bacterias por el  ?"			"microscopio"	"algoritmo"		"paracaídas"	"phrase_43.wav"			$ROJO				"Solicitado incongruente";
	12			"El dentista le extrajo la  ?"								"muela"			"encía"			"estufa"			"phrase_11.wav"			$VERDE			"Solicitado congruente";
	13			"A la señora le gustaba planchar la  ?"					"ropa"			"tela"			"gota"			"phrase_12.wav"			$VERDE			"Solicitado congruente";
	14			"Exprimió las naranjas para hacer  ?"						"zumo"			"vino"			"piso"			"phrase_13.wav"			$VERDE			"Solicitado congruente";
	15			"Para ventilar el salón, abrió la  ?"						"ventana"		"persiana"		"corona"			"phrase_14.wav"			$VERDE			"Solicitado congruente";
	16			"El guitarrista, tocó las cuerdas de la  ?"				"guitarra"		"melodía"		"pradera"		"phrase_15.wav"			$VERDE			"Solicitado congruente";
	17			"Puso el plato en el microondas, para calentar la  ?"	"comida"			"cocina"			"colada"			"phrase_16.wav"			$VERDE			"Solicitado congruente";
	18			"La bailarina de ballet, se ató las  ?"					"zapatillas"	"botas"			"ranas"			"phrase_17.wav"			$VERDE			"Solicitado congruente";
	19			"El bombero apagó el fuego con la  ?"						"manguera"		"sirena"			"varilla"		"phrase_18.wav"			$VERDE			"Solicitado congruente";
	20			"El leñador está talando el  ?"								"árbol"			"hacha"			"barco"			"phrase_19.wav"			$VERDE			"Solicitado congruente";
	145			"El estudiante escuchó la explicación del  ?"			"profesor"		"ayudante"		"platillo"		"phrase_44.wav"			$ROJO				"Solicitado incongruente";
	146			"Le rodeaba la nieve y sintió mucho  ?"					"frío"			"calor"			"pienso"			"phrase_45.wav"			$ROJO				"Solicitado incongruente";
	21			"Para aparcar el coche, giró el  ?"							"volante"		"embrague"		"cartero"		"phrase_20.wav"			$ROJO				"Solicitado incongruente";
	22			"El panadero está amasando el  ?"							"pan "			"trigo"			"tren"			"phrase_21.wav"			$ROJO				"Solicitado incongruente";
	23			"El cirujano operó, cortando con el  ?"					"bisturí"		"cuchillo"		"caracol"		"phrase_22.wav"			$ROJO				"Solicitado incongruente";
	24			"Para firmar la carta, utilizó un  ?"						"bolígrafo"		"archivo"		"teléfono"		"phrase_23.wav"			$ROJO				"Solicitado incongruente";
	25			"Para enfriar la bebida, le echó  ?"						"hielo"			"vapor"			"hongo"			"phrase_24.wav"			$ROJO				"Solicitado incongruente";
	170			"El coche rugía al encender su  ?"							"motor"			"turbo"			"grano"			"phrase_69.wav"			$VERDE			"Solicitado congruente";
	26			"El ciclista, infló las ruedas de la  ?"					"bicicleta"		"manubrio"		"paraguas"		"phrase_25.wav"			$ROJO				"Solicitado incongruente";
	27			"Para abrir la puerta, metió la llave en la  ?"			"cerradura"		"manilla "		"cobertura"		"phrase_26.wav"			$ROJO				"Solicitado incongruente";
	28			"El leñador, cortó la leña con el  ?"						"hacha"			"bosque"			"ciervo"			"phrase_27.wav"			$ROJO				"Solicitado incongruente";
	29			"El barbero usó la navaja, para afeitarle la  ?"		"barba"			"perilla"		"jaula"			"phrase_28.wav"			$ROJO				"Solicitado incongruente";
	30			"El golfista, golpeó la pelota con el  ?"					"palo"			"bola"			"tapa"			"phrase_29.wav"			$ROJO				"Solicitado incongruente";
	31			"El gladiador, se protegió con el  ?"						"escudo"			"espada"			"lámpara"		"phrase_30.wav"			$ROJO				"Solicitado incongruente";
	171			"El catador, disfrutó el aroma del  ?"						"vino"			"agua"			"pelo"			"phrase_70.wav"			$VERDE			"Solicitado congruente";
	32			"El arquero tensó la flecha con el  ?"						"arco"			"bala"			"lupa"			"phrase_31.wav"			$ROJO				"Solicitado incongruente";
	33			"En su cumpleaños, el niño sopló las  ?"					"velas"			"tartas"			"piedras"		"phrase_32.wav"			$ROJO				"Solicitado incongruente";
	34			"El payaso sopló para inflar un  ?"							"globo"			"viento"			"ombligo"		"phrase_33.wav"			$ROJO				"Solicitado incongruente";
	35			"El cocinero, cortó el jamón con el  ?"					"cuchillo"		"tenedor"		"gobierno"		"phrase_34.wav"			$ROJO				"Solicitado incongruente";
	36			"El tenista golpeó la pelota con la  ?"					"raqueta"		"red"				"estatua"		"phrase_35.wav"			$ROJO				"Solicitado incongruente";
	37			"Antes de comer se lavó las  ?"								"manos"			"uñas"			"obras"			"phrase_36.wav"			$ROJO				"Solicitado incongruente";
	172			"En el anillo, resplandecía un enorme  ?"					"diamante"		"granate"		"coyote"			"phrase_71.wav"			$VERDE			"Solicitado congruente";
	38			"El jugador de póker barajó las  ?"							"cartas"			"fichas"			"voces"			"phrase_37.wav"			$ROJO				"Solicitado incongruente";
	173			"La música del vecino suena a todo  ?"						"volumen"		"tamaño"			"sobrino"		"phrase_72.wav"			$VERDE			"Solicitado congruente";
	39			"Desde la orilla, el pescador lanzó la  ?"				"caña"			"trucha"			"grúa"			"phrase_38.wav"			$ROJO				"Solicitado incongruente";
	40			"Preparó la cafetera para hacer un  ?"						"café"			"cacao"			"pañuelo"		"phrase_39.wav"			$ROJO				"Solicitado incongruente";
};

TEMPLATE "Hayling_10sg_parte2_Prueba_Espectros_Hck.tem"  {
	item 		frase                                           		respCong			respNeut			respIncong     fichero         			colorMarco		condicion	;
	21			"Para aparcar el coche, giró el  ?"							"volante"		"embrague"		"cartero"		"phrase_20.wav"			$VERDE			"Solicitado congruente";
	172			"En el anillo, resplandecía un enorme  ?"					"diamante"		"granate"		"coyote"			"phrase_71.wav"			$ROJO				"Solicitado incongruente";	
	22			"El panadero está amasando el  ?"							"pan "			"trigo"			"tren"			"phrase_21.wav"			$VERDE			"Solicitado congruente";
	23			"El cirujano operó, cortando con el  ?"					"bisturí"		"cuchillo"		"caracol"		"phrase_22.wav"			$VERDE			"Solicitado congruente";
	24			"Para firmar la carta, utilizó un  ?"						"bolígrafo"		"archivo"		"teléfono"		"phrase_23.wav"			$VERDE			"Solicitado congruente";
	25			"Para enfriar la bebida, le echó  ?"						"hielo"			"vapor"			"hongo"			"phrase_24.wav"			$VERDE			"Solicitado congruente";
	26			"El ciclista, infló las ruedas de la  ?"					"bicicleta"		"manubrio"		"paraguas"		"phrase_25.wav"			$VERDE			"Solicitado congruente";
	27			"Para abrir la puerta, metió la llave en la  ?"			"cerradura"		"manilla "		"cobertura"		"phrase_26.wav"			$VERDE			"Solicitado congruente";
	28			"El leñador, cortó la leña con el  ?"						"hacha"			"bosque"			"ciervo"			"phrase_27.wav"			$VERDE			"Solicitado congruente";
	29			"El barbero usó la navaja, para afeitarle la  ?"		"barba"			"perilla"		"jaula"			"phrase_28.wav"			$VERDE			"Solicitado congruente";
	30			"El golfista, golpeó la pelota con el  ?"					"palo"			"bola"			"tapa"			"phrase_29.wav"			$VERDE			"Solicitado congruente";
	173			"La música del vecino suena a todo  ?"						"volumen"		"tamaño"			"sobrino"		"phrase_72.wav"			$ROJO				"Solicitado incongruente";
	31			"El gladiador, se protegió con el  ?"						"escudo"			"espada"			"lámpara"		"phrase_30.wav"			$VERDE			"Solicitado congruente";
	32			"El arquero tensó la flecha con el  ?"						"arco"			"bala"			"lupa"			"phrase_31.wav"			$VERDE			"Solicitado congruente";
	33			"En su cumpleaños, el niño sopló las  ?"					"velas"			"tartas"			"piedras"		"phrase_32.wav"			$VERDE			"Solicitado congruente";
	34			"El payaso sopló para inflar un  ?"							"globo"			"viento"			"ombligo"		"phrase_33.wav"			$VERDE			"Solicitado congruente";
	35			"El cocinero, cortó el jamón con el  ?"					"cuchillo"		"tenedor"		"gobierno"		"phrase_34.wav"			$VERDE			"Solicitado congruente";
	36			"El tenista golpeó la pelota con la  ?"					"raqueta"		"red"				"estatua"		"phrase_35.wav"			$VERDE			"Solicitado congruente";
	37			"Antes de comer se lavó las  ?"								"manos"			"uñas"			"obras"			"phrase_36.wav"			$VERDE			"Solicitado congruente";
	38			"El jugador de póker barajó las  ?"							"cartas"			"fichas"			"voces"			"phrase_37.wav"			$VERDE			"Solicitado congruente";
	39			"Desde la orilla, el pescador lanzó la  ?"				"caña"			"trucha"			"grúa"			"phrase_38.wav"			$VERDE			"Solicitado congruente";
	174			"Estaba en el cine para ver una  ?"							"película"		"pantalla"		"decisión"		"phrase_73.wav"			$ROJO				"Solicitado incongruente";
	40			"Preparó la cafetera para hacer un  ?"						"café"			"cacao"			"pañuelo"		"phrase_39.wav"			$VERDE			"Solicitado congruente";
	175			"El científico entendió la solución del  ?"				"problema"		"complejo"		"cangrejo"		"phrase_74.wav"			$ROJO				"Solicitado incongruente";
	41			"Hay un edredón grueso sobre la  ?"							"cama"			"mesa"			"pala"			"phrase_40.wav"			$ROJO				"Solicitado incongruente";
	42			"La niña guapa se miró en el  ?"								"espejo"			"cristal"		"tejado"			"phrase_41.wav"			$ROJO				"Solicitado incongruente";
	43			"Los fuegos artificiales iluminaban el  ?"				"cielo"			"parque"			"arroz"			"phrase_42.wav"			$ROJO				"Solicitado incongruente";
	44			"El científico observó las bacterias por el  ?"			"microscopio"	"algoritmo"		"paracaídas"	"phrase_43.wav"			$ROJO				"Solicitado incongruente";
	45			"El estudiante escuchó la explicación del  ?"			"profesor"		"ayudante"		"platillo"		"phrase_44.wav"			$ROJO				"Solicitado incongruente";
	46			"Le rodeaba la nieve y sintió mucho  ?"					"frío"			"calor"			"pienso"			"phrase_45.wav"			$ROJO				"Solicitado incongruente";
	113			"A la señora le gustaba planchar la  ?"					"ropa"			"tela"			"gota"			"phrase_12.wav"			$VERDE			"Solicitado congruente";
	47			"Estaba en el mar y vio la aleta de un  ?"				"tiburón"		"bacalao"		"tranvía"		"phrase_46.wav"			$ROJO				"Solicitado incongruente";
	48			"Vio la lava saliendo del crater del  ?"					"volcán"			"médano"			"mantel"			"phrase_47.wav"			$ROJO				"Solicitado incongruente";
	49			"En el bosque, se oía el canto de los  ?"					"pájaros"		"ratones"		"zapatos"		"phrase_48.wav"			$ROJO				"Solicitado incongruente";
	50			"En la granja, se escuchó el ladrido de los  ?"			"perros"			"gatos"			"cables"			"phrase_49.wav"			$ROJO				"Solicitado incongruente";
	51			"Vio un relámpago y escuchó el  ?"							"trueno"			"rayo"			"sabor"			"phrase_50.wav"			$ROJO				"Solicitado incongruente";
	52			"Se despertó a la mañana con el canto del  ?"			"gallo"			"grillo"			"clavo"			"phrase_51.wav"			$ROJO				"Solicitado incongruente";
	53			"Ella miraba la calle a través de la  ?"					"ventana"		"cortina"		"televisión"	"phrase_52.wav"			$ROJO				"Solicitado incongruente";
	115			"Para ventilar el salón, abrió la  ?"						"ventana"		"persiana"		"corona"			"phrase_14.wav"			$VERDE			"Solicitado congruente";
	54			"El tacto de la seda es muy  ?"								"suave"			"áspera"			"líquida"		"phrase_53.wav"			$ROJO				"Solicitado incongruente";
	55			"La niña se durmió porque tenía  ?"							"sueño"			"calor"			"canto"			"phrase_54.wav"			$ROJO				"Solicitado incongruente";
	56			"La enamorada, olió la rosa de color  ?"					"rojo"			"azul"			"taza"			"phrase_55.wav"			$ROJO				"Solicitado incongruente";
	57			"Junto al estanque, se oía el croar de las  ?"			"ranas"			"algas"			"mantas"			"phrase_56.wav"			$ROJO				"Solicitado incongruente";
	58			"En el cumpleaños, probé una porción de  ?"				"tarta"			"crema"			"clavo"			"phrase_57.wav"			$ROJO				"Solicitado incongruente";
	59			"El oso saboreó la dulce y pegajosa  ?"					"miel"			"flor"			"hoz"				"phrase_58.wav"			$ROJO				"Solicitado incongruente";
	114			"Exprimió las naranjas para hacer  ?"						"zumo"			"vino"			"piso"			"phrase_13.wav"			$VERDE			"Solicitado congruente";
	60			"La modelo, miró su reflejo en el  ?"						"espejo"			"camarín"		"camilla"		"phrase_59.wav"			$ROJO				"Solicitado incongruente";
	116			"El guitarrista, tocó las cuerdas de la  ?"				"guitarra"		"melodía"		"pradera"		"phrase_15.wav"			$VERDE			"Solicitado congruente";
	61			"En la puerta de la calle sonó el  ?"						"timbre"			"reloj"			"dorado"			"phrase_60.wav"			$VERDE			"Solicitado congruente";
	62			"El paraguas está mojado después de la  ?"				"lluvia"			"nieve"			"tarta"			"phrase_61.wav"			$VERDE			"Solicitado congruente";
	63			"El bebé tenía hambre y se tomó el  ?"						"biberón"		"botellón"		"tímido"			"phrase_62.wav"			$VERDE			"Solicitado congruente";
	133			"En su cumpleaños, el niño sopló las  ?"					"velas"			"tartas"			"piedras"		"phrase_32.wav"			$ROJO				"Solicitado incongruente";
	64			"El potaje estaba soso, pues le faltaba  ?"				"sal"				"cal"				"sol"				"phrase_63.wav"			$VERDE			"Solicitado congruente";
	65			"La llave quedó atascada en la  ?"							"cerradura"		"rendija"		"botella"		"phrase_64.wav"			$VERDE			"Solicitado congruente";
	66			"En la playa, el sol calentó la  ?"							"arena"			"sombra"			"cartera"		"phrase_65.wav"			$VERDE			"Solicitado congruente";
	67			"El cielo estaba soleado, pues no había ni una  ?"		"nube"			"lluvia"			"pesa"			"phrase_66.wav"			$VERDE			"Solicitado congruente";
	68			"Escuchó los maullidos del  ?"								"gato"			"perro"			"pico"			"phrase_67.wav"			$VERDE			"Solicitado congruente";
	69			"Caen las hojas secas, pues ya llegó el  ?"				"otoño"			"verano"			"sabor"			"phrase_68.wav"			$VERDE			"Solicitado congruente";
	134			"El payaso sopló para inflar un  ?"							"globo"			"viento"			"ombligo"		"phrase_33.wav"			$ROJO				"Solicitado incongruente";
	70			"El coche rugía al encender su  ?"							"motor"			"turbo"			"grano"			"phrase_69.wav"			$VERDE			"Solicitado congruente";
	71			"El catador, disfrutó el aroma del  ?"						"vino"			"agua"			"pelo"			"phrase_70.wav"			$VERDE			"Solicitado congruente";
	72			"En el anillo, resplandecía un enorme  ?"					"diamante"		"granate"		"coyote"			"phrase_71.wav"			$VERDE			"Solicitado congruente";
	73			"La música del vecino suena a todo  ?"						"volumen"		"tamaño"			"sobrino"		"phrase_72.wav"			$VERDE			"Solicitado congruente";
	74			"Estaba en el cine para ver una  ?"							"película"		"pantalla"		"decisión"		"phrase_73.wav"			$VERDE			"Solicitado congruente";
	75			"El científico entendió la solución del  ?"				"problema"		"complejo"		"cangrejo"		"phrase_74.wav"			$VERDE			"Solicitado congruente";
	76			"Vio las joyas en el escaparate de la  ?"					"joyería"		"pescadería"	"impresora"		"phrase_75.wav"			$VERDE			"Solicitado congruente";
	77			"En el acantilado, escuchó las olas del  ?"				"mar"				"lago"			"establo"		"phrase_76.wav"			$VERDE			"Solicitado congruente";
	78			"Vio un tren acercarse a la  ?"								"estación"		"guagua"			"chimenea"		"phrase_77.wav"			$VERDE			"Solicitado congruente";
	79			"Los huevos del pájaro están en el  ?"						"nido"			"corral"			"camión"			"phrase_78.wav"			$VERDE			"Solicitado congruente";
	135			"El cocinero, cortó el jamón con el  ?"					"cuchillo"		"tenedor"		"gobierno"		"phrase_34.wav"			$ROJO				"Solicitado incongruente";
	80			"En la torre de la iglesia sonó la  ?"						"campana"		"misa"			"trampa"			"phrase_79.wav"			$VERDE			"Solicitado congruente";
	136			"El tenista golpeó la pelota con la  ?"					"raqueta"		"red"				"estatua"		"phrase_35.wav"			$ROJO				"Solicitado incongruente";
	1			"El manitas, clavó el clavo con el  ?"						"martillo"		"golpe"			"museo"			"phrase_00.wav"			$ROJO				"Solicitado incongruente";
	2			"El granjero, estuvo ordeñando a la  ?"					"vaca"			"leche"			"roca"			"phrase_01.wav"			$ROJO				"Solicitado incongruente";
	3			"La mujer, usó sacacorchos para abrir la  ?"				"botella"		"vasija"			"hierba"			"phrase_02.wav"			$ROJO				"Solicitado incongruente";
	4			"Para protegerse de la lluvia, abrió el  ?"				"paraguas"		"periódico"		"abogado"		"phrase_03.wav"			$ROJO				"Solicitado incongruente";
	5			"Para hacer la ensalada, cortó lechuga y  ?"				"tomate"			"aceite"			"sorteo"			"phrase_04.wav"			$ROJO				"Solicitado incongruente";
	143			"Los fuegos artificiales iluminaban el  ?"				"cielo"			"parque"			"arroz"			"phrase_42.wav"			$VERDE			"Solicitado congruente";
	6			"Se sonó la nariz para quitarse los  ?"					"mocos"			"virus"			"juegos"			"phrase_05.wav"			$ROJO				"Solicitado incongruente";
	7			"En la biblioteca, el estudiante hojeó un  ?"			"libro"			"mapa"			"volcán"			"phrase_06.wav"			$ROJO				"Solicitado incongruente";
	8			"Para prevenir las caries, se cepilló los  ?"			"dientes"		"labios"			"valles"			"phrase_07.wav"			$ROJO				"Solicitado incongruente";
	9			"La niña come la sopa con la  ?"								"cuchara"		"salsa"			"tormenta"		"phrase_08.wav"			$ROJO				"Solicitado incongruente";
	10			"Fue al cajero automático a retirar  ?"					"dinero"			"cartera"		"tintero"		"phrase_09.wav"			$ROJO				"Solicitado incongruente";
	11			"El fumador, encendió un  ?"									"cigarrillo"	"tabaco"			"ganado"			"phrase_10.wav"			$ROJO				"Solicitado incongruente";
	144			"El científico observó las bacterias por el  ?"			"microscopio"	"algoritmo"		"paracaídas"	"phrase_43.wav"			$VERDE			"Solicitado congruente";
	12			"El dentista le extrajo la  ?"								"muela"			"encía"			"estufa"			"phrase_11.wav"			$ROJO				"Solicitado incongruente";
	13			"A la señora le gustaba planchar la  ?"					"ropa"			"tela"			"gota"			"phrase_12.wav"			$ROJO				"Solicitado incongruente";
	14			"Exprimió las naranjas para hacer  ?"						"zumo"			"vino"			"piso"			"phrase_13.wav"			$ROJO				"Solicitado incongruente";
	15			"Para ventilar el salón, abrió la  ?"						"ventana"		"persiana"		"corona"			"phrase_14.wav"			$ROJO				"Solicitado incongruente";
	16			"El guitarrista, tocó las cuerdas de la  ?"				"guitarra"		"melodía"		"pradera"		"phrase_15.wav"			$ROJO				"Solicitado incongruente";
	17			"Puso el plato en el microondas, para calentar la  ?"	"comida"			"cocina"			"colada"			"phrase_16.wav"			$ROJO				"Solicitado incongruente";
	18			"La bailarina de ballet, se ató las  ?"					"zapatillas"	"botas"			"ranas"			"phrase_17.wav"			$ROJO				"Solicitado incongruente";
	19			"El bombero apagó el fuego con la  ?"						"manguera"		"sirena"			"varilla"		"phrase_18.wav"			$ROJO				"Solicitado incongruente";
	145			"El estudiante escuchó la explicación del  ?"			"profesor"		"ayudante"		"platillo"		"phrase_44.wav"			$VERDE			"Solicitado congruente";
	20			"El leñador está talando el  ?"								"árbol"			"hacha"			"barco"			"phrase_19.wav"			$ROJO				"Solicitado incongruente";
	146			"Le rodeaba la nieve y sintió mucho  ?"					"frío"			"calor"			"pienso"			"phrase_45.wav"			$VERDE			"Solicitado congruente";
};