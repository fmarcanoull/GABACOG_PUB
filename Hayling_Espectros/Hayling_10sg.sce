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

trial{
	trial_mri_pulse = 1;
}esperando_fmri_pulso;


################################ PROGRAMA ########################################### 

trial esperando_fmri_texto;
trial esperando_fmri_pulso;

TEMPLATE "Hayling.tem" randomize {
	item 		frase                                           		respCong			respNeut			respIncong     fichero         			condicion		;
	1			"El manitas, clavó el clavo con el  ?"						"martillo"		"golpe"			"museo"			"phrase_00.wav"			"VERDE"			;
	2			"El granjero, estuvo ordeñando a la  ?"					"vaca"			"leche"			"roca"			"phrase_01.wav"			"VERDE"			;
	3			"La mujer, usó sacacorchos para abrir la  ?"				"botella"		"vasija"			"hierba"			"phrase_02.wav"			"VERDE"			;
	4			"Para protegerse de la lluvia, abrió el  ?"				"paraguas"		"periódico"		"abogado"		"phrase_03.wav"			"VERDE"			;
	5			"Para hacer la ensalada, cortó lechuga y  ?"				"tomate"			"aceite"			"sorteo"			"phrase_04.wav"			"VERDE"			;
	6			"Se sonó la nariz para quitarse los  ?"					"mocos"			"virus"			"juegos"			"phrase_05.wav"			"VERDE"			;
	7			"En la biblioteca, el estudiante hojeó un  ?"			"libro"			"mapa"			"volcán"			"phrase_06.wav"			"VERDE"			;
	8			"Para prevenir las caries, se cepilló los  ?"			"dientes"		"labios"			"valles"			"phrase_07.wav"			"VERDE"			;
	9			"La niña come la sopa con la  ?"								"cuchara"		"salsa"			"tormenta"		"phrase_08.wav"			"VERDE"			;
	10			"Fue al cajero automático a retirar  ?"					"dinero"			"cartera"		"tintero"		"phrase_09.wav"			"VERDE"			;
	11			"El fumador, encendió un  ?"									"cigarrillo"	"tabaco"			"ganado"			"phrase_10.wav"			"VERDE"			;
	12			"El dentista le extrajo la  ?"								"muela"			"encía"			"estufa"			"phrase_11.wav"			"VERDE"			;
	13			"A la señora le gustaba planchar la  ?"					"ropa"			"tela"			"gota"			"phrase_12.wav"			"VERDE"			;
	14			"Exprimió las naranjas para hacer  ?"						"zumo"			"vino"			"piso"			"phrase_13.wav"			"VERDE"			;
	15			"Para ventilar el salón, abrió la  ?"						"ventana"		"persiana"		"corona"			"phrase_14.wav"			"VERDE"			;
	16			"El guitarrista, tocó las cuerdas de la  ?"				"guitarra"		"melodía"		"pradera"		"phrase_15.wav"			"VERDE"			;
	17			"Puso el plato en el microondas, para calentar la  ?"	"comida"			"cocina"			"colada"			"phrase_16.wav"			"VERDE"			;
	18			"La bailarina de ballet, se ató las  ?"					"zapatillas"	"botas"			"ranas"			"phrase_17.wav"			"VERDE"			;
	19			"El bombero apagó el fuego con la  ?"						"manguera"		"sirena"			"varilla"		"phrase_18.wav"			"VERDE"			;
	20			"El leñador está talando el  ?"								"árbol"			"hacha"			"barco"			"phrase_19.wav"			"VERDE"			;
	21			"Para aparcar el coche, giró el  ?"							"volante"		"embrague"		"cartero"		"phrase_20.wav"			"ROJO"			;
	22			"El panadero está amasando el  ?"							"pan "			"trigo"			"tren"			"phrase_21.wav"			"ROJO"			;
	23			"El cirujano operó, cortando con el  ?"					"bisturí"		"cuchillo"		"caracol"		"phrase_22.wav"			"ROJO"			;
	24			"Para firmar la carta, utilizó un  ?"						"bolígrafo"		"archivo"		"teléfono"		"phrase_23.wav"			"ROJO"			;
	25			"Para enfriar la bebida, le echó  ?"						"hielo"			"vapor"			"hongo"			"phrase_24.wav"			"ROJO"			;
	26			"El ciclista, infló las ruedas de la  ?"					"bicicleta"		"manubrio"		"paraguas"		"phrase_25.wav"			"ROJO"			;
	27			"Para abrir la puerta, metió la llave en la  ?"			"cerradura"		"manilla "		"cobertura"		"phrase_26.wav"			"ROJO"			;
	28			"El leñador, cortó la leña con el  ?"						"hacha"			"bosque"			"ciervo"			"phrase_27.wav"			"ROJO"			;
	29			"El barbero usó la navaja, para afeitarle la  ?"		"barba"			"perilla"		"jaula"			"phrase_28.wav"			"ROJO"			;
	30			"El golfista, golpeó la pelota con el  ?"					"palo"			"bola"			"tapa"			"phrase_29.wav"			"ROJO"			;
	31			"El gladiador, se protegió con el  ?"						"escudo"			"espada"			"lámpara"		"phrase_30.wav"			"ROJO"			;
	32			"El arquero tensó la flecha con el  ?"						"arco"			"bala"			"lupa"			"phrase_31.wav"			"ROJO"			;
	33			"En su cumpleaños, el niño sopló las  ?"					"velas"			"tartas"			"piedras"		"phrase_32.wav"			"ROJO"			;
	34			"El payaso sopló para inflar un  ?"							"globo"			"viento"			"ombligo"		"phrase_33.wav"			"ROJO"			;
	35			"El cocinero, cortó el jamón con el  ?"					"cuchillo"		"tenedor"		"gobierno"		"phrase_34.wav"			"ROJO"			;
	36			"El tenista golpeó la pelota con la  ?"					"raqueta"		"red"				"estatua"		"phrase_35.wav"			"ROJO"			;
	37			"Antes de comer se lavó las  ?"								"manos"			"uñas"			"obras"			"phrase_36.wav"			"ROJO"			;
	38			"El jugador de póker barajó las  ?"							"cartas"			"fichas"			"voces"			"phrase_37.wav"			"ROJO"			;
	39			"Desde la orilla, el pescador lanzó la  ?"				"caña"			"trucha"			"grúa"			"phrase_38.wav"			"ROJO"			;
	40			"Preparó la cafetera para hacer un  ?"						"café"			"cacao"			"pañuelo"		"phrase_39.wav"			"ROJO"			;
	41			"Hay un edredón grueso sobre la  ?"							"cama"			"mesa"			"pala"			"phrase_40.wav"			"VERDE"			;
	42			"La niña guapa se miró en el  ?"								"espejo"			"cristal"		"tejado"			"phrase_41.wav"			"VERDE"			;
	43			"Los fuegos artificiales iluminaban el  ?"				"cielo"			"parque"			"arroz"			"phrase_42.wav"			"VERDE"			;
	44			"El científico observó las bacterias por el  ?"			"microscopio"	"algoritmo"		"paracaídas"	"phrase_43.wav"			"VERDE"			;
	45			"El estudiante escuchó la explicación del  ?"			"profesor"		"ayudante"		"platillo"		"phrase_44.wav"			"VERDE"			;
	46			"Le rodeaba la nieve y sintió mucho  ?"					"frío"			"calor"			"pienso"			"phrase_45.wav"			"VERDE"			;
	47			"Estaba en el mar y vio la aleta de un  ?"				"tiburón"		"bacalao"		"tranvía"		"phrase_46.wav"			"VERDE"			;
	48			"Vio la lava saliendo del crater del  ?"					"volcán"			"médano"			"mantel"			"phrase_47.wav"			"VERDE"			;
	49			"En el bosque, se oía el canto de los  ?"					"pájaros"		"ratones"		"zapatos"		"phrase_48.wav"			"VERDE"			;
	50			"En la granja, se escuchó el ladrido de los  ?"			"perros"			"gatos"			"cables"			"phrase_49.wav"			"VERDE"			;
	51			"Vio un relámpago y escuchó el  ?"							"trueno"			"rayo"			"sabor"			"phrase_50.wav"			"VERDE"			;
	52			"Se despertó a la mañana con el canto del  ?"			"gallo"			"grillo"			"clavo"			"phrase_51.wav"			"VERDE"			;
	53			"Ella miraba la calle a través de la  ?"					"ventana"		"cortina"		"televisión"	"phrase_52.wav"			"VERDE"			;
	54			"El tacto de la seda es muy  ?"								"suave"			"áspera"			"líquida"		"phrase_53.wav"			"VERDE"			;
	55			"La niña se durmió porque tenía  ?"							"sueño"			"calor"			"canto"			"phrase_54.wav"			"VERDE"			;
	56			"La enamorada, olió la rosa de color  ?"					"rojo"			"azul"			"taza"			"phrase_55.wav"			"VERDE"			;
	57			"Junto al estanque, se oía el croar de las  ?"			"ranas"			"algas"			"mantas"			"phrase_56.wav"			"VERDE"			;
	58			"En el cumpleaños, probé una porción de  ?"				"tarta"			"crema"			"clavo"			"phrase_57.wav"			"VERDE"			;
	59			"El oso saboreó la dulce y pegajosa  ?"					"miel"			"flor"			"hoz"				"phrase_58.wav"			"VERDE"			;
	60			"La modelo, miró su reflejo en el  ?"						"espejo"			"camarín"		"camilla"		"phrase_59.wav"			"VERDE"			;
	61			"En la puerta de la calle sonó el  ?"						"timbre"			"reloj"			"dorado"			"phrase_60.wav"			"ROJO"			;
	62			"El paraguas está mojado después de la  ?"				"lluvia"			"nieve"			"tarta"			"phrase_61.wav"			"ROJO"			;
	63			"El bebé tenía hambre y se tomó el  ?"						"biberón"		"botellón"		"tímido"			"phrase_62.wav"			"ROJO"			;
	64			"El potaje estaba soso, pues le faltaba  ?"				"sal"				"cal"				"sol"				"phrase_63.wav"			"ROJO"			;
	65			"La llave quedó atascada en la  ?"							"cerradura"		"rendija"		"botella"		"phrase_64.wav"			"ROJO"			;
	66			"En la playa, el sol calentó la  ?"							"arena"			"sombra"			"cartera"		"phrase_65.wav"			"ROJO"			;
	67			"El cielo estaba soleado, pues no había ni una  ?"		"nube"			"lluvia"			"pesa"			"phrase_66.wav"			"ROJO"			;
	68			"Escuchó los maullidos del  ?"								"gato"			"perro"			"pico"			"phrase_67.wav"			"ROJO"			;
	69			"Caen las hojas secas, pues ya llegó el  ?"				"otoño"			"verano"			"sabor"			"phrase_68.wav"			"ROJO"			;
	70			"El coche rugía al encender su  ?"							"motor"			"turbo"			"grano"			"phrase_69.wav"			"ROJO"			;
	71			"El catador, disfrutó el aroma del  ?"						"vino"			"agua"			"pelo"			"phrase_70.wav"			"ROJO"			;
	72			"En el anillo, resplandecía un enorme  ?"					"diamante"		"granate"		"coyote"			"phrase_71.wav"			"ROJO"			;
	73			"La música del vecino suena a todo  ?"						"volumen"		"tamaño"			"sobrino"		"phrase_72.wav"			"ROJO"			;
	74			"Estaba en el cine para ver una  ?"							"película"		"pantalla"		"decisión"		"phrase_73.wav"			"ROJO"			;
	75			"El científico entendió la solución del  ?"				"problema"		"complejo"		"cangrejo"		"phrase_74.wav"			"ROJO"			;
	76			"Vio las joyas en el escaparate de la  ?"					"joyería"		"pescadería"	"impresora"		"phrase_75.wav"			"ROJO"			;
	77			"En el acantilado, escuchó las olas del  ?"				"mar"				"lago"			"establo"		"phrase_76.wav"			"ROJO"			;
	78			"Vio un tren acercarse a la  ?"								"estación"		"guagua"			"chimenea"		"phrase_77.wav"			"ROJO"			;
	79			"Los huevos del pájaro están en el  ?"						"nido"			"corral"			"camión"			"phrase_78.wav"			"ROJO"			;
	80			"En la torre de la iglesia sonó la  ?"						"campana"		"misa"			"trampa"			"phrase_79.wav"			"ROJO				;

};