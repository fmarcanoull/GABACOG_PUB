# This scenario assumes there is a file "HAYLING", 
# in the default stimuli directory
#
# TODO:  1. Selección de botones de de entrada. Actualmente 4. Deben ser 3.
#		   2. Los audios son de 4000ms (¿muy justo para reajustes de tiempos debido a retrasos del OS o HW?) Probar con medidas reales. 

scenario = "HAYLING FMRI. 10Sg / trial"; 
scenario_type = fMRI;
#scenario_type = fMRI_emulation;

# no_logfile = true;
default_delta_time = 1;   
default_font_size = 1;

### El TR se deberá ajustar a la rapidez de muestreo para el experimento 
### Recordar que para MRS, los tiempos de relajación son generalmente más
### largos que los necesitados para fMRI
$TR = 2000;  		
$NUMERO_TR_POR_TRIAL = 5; 
$TIEMPO_TOTAL_TRIAL_ms = '$NUMERO_TR_POR_TRIAL * $TR - 200'; ### Debe ser un poco menor a 10000 ms para que termine un poco antes del próximo pulso
$NUMERO_ESPECTROS_AGUA_CV_DDA = 2;
$NUMERO_ESPECTROS_TRANSITORIOS_ONOFF = 2;
$PRIMER_PULSO_DESPUES_DUMMY_MENOS_1 = '$NUMERO_ESPECTROS_AGUA_CV_DDA * $NUMERO_ESPECTROS_TRANSITORIOS_ONOFF'; ## Primer pulso == en tiempo 0
$TIEMPO_DUMMY = '$PRIMER_PULSO_DESPUES_DUMMY_MENOS_1 * $TR';


scan_period = $TR;   

# slices(no se hara sino con volumenes, no con slices)
pulses_per_scan = 1;
pulse_code = 30; 

active_buttons = 4;
button_codes = 1, 2, 3, 4;


$DummyTime = 0;			   				# Los Dummies no emiten pulsos de volumen. 

$ImageWidth = 800;
$ImageHeight = 600;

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
picture {text {caption = "+"; font_size = 32; font_color = "64,64,64";};x=0;y=0;} Cruz;

## Trucos para pasar valores de variables SDL a PCL
text{ caption = "$TR";} TR_ms_TEXT;  		
text{ caption = "$NUMERO_TR_POR_TRIAL";} N_TR_TEXT;
text{ caption = "$PRIMER_PULSO_DESPUES_DUMMY_MENOS_1";} PRIMER_PULSO_DESPUES_DUMMY_MENOS_1_TEXT;




trial{
	picture{
		background_color=0,0,0;
		text{
			caption="ESPERANDO TRIGGER fMRI";
			font_size=40;
		};
		x=0;y=0;
	};
	time=0;
	code = "EsperandoTriggerFMRI";
}esperando_trigger_fmri;


################################ PROGRAMA ########################################### 

TEMPLATE "Hayling_10sg_Spectra.tem"  {
	item 		frase                                           		respCong			respNeut			respIncong     fichero         			colorMarco		condicion				;
	1	"En la noche clara brillaba la..."	"luna"	"farola"	"manta"	"phrase_00.wav"		$VERDE		"Solicitado congruente";
	2	"En el observatorio astronómico hay un..."	"telescopio"	"microscopio"	"dinosaurio"	"phrase_01.wav"		$VERDE		"Solicitado congruente";
	3	"El delincuente ya está encerrado en la..."	"cárcel"	"comisaría"	"caricia"	"phrase_02.wav"		$VERDE		"Solicitado congruente";
	4	"En el zoo se escuchó el rugido del..."	"león"	"cebra"	"carro"	"phrase_03.wav"		$VERDE		"Solicitado congruente";
	5	"El huracán arrancó las tejas del..."	"tejado"	"pueblo"	"bolso"	"phrase_04.wav"		$VERDE		"Solicitado congruente";
	6	"En los tejados hay paneles..."	"solares"	"lunares"	"acuáticos"	"phrase_05.wav"		$VERDE		"Solicitado congruente";
	7	"En el corral se oía el cacareo de las..."	"gallinas"	"gaviotas"	"melenas"	"phrase_06.wav"		$VERDE		"Solicitado congruente";
	8	"El pastor vio a un lobo llevándose una..."	"oveja"	"lana"	"palma"	"phrase_07.wav"		$VERDE		"Solicitado congruente";
	9	"En la fachada del palacio ondeaban las..."	"banderas"	"torres"	"meriendas"	"phrase_08.wav"		$VERDE		"Solicitado congruente";
	10	"En el aeropuerto se han cancelado los..."	"vuelos"	"anuncios"	"amigos"	"phrase_09.wav"		$VERDE		"Solicitado congruente";
	11	"Las pistas de esquí se han cubierto de..."	"nieve"	"esquís"	"pintura"	"phrase_10.wav"		$VERDE		"Solicitado congruente";
	12	"Sigo viendo películas de indios y ..."	"vaqueros"	"duelos"	"quioscos"	"phrase_11.wav"		$VERDE		"Solicitado congruente";
	13	"Con la emoción notó los latidos de su..."	"corazón"	"arteria"	"bufanda"	"phrase_12.wav"		$VERDE		"Solicitado congruente";
	14	"La noche de San Juan se huele el humo de las..."	"hogueras"	"llamas"	"trompetas"	"phrase_13.wav"		$VERDE		"Solicitado congruente";
	15	"Junto a la colmena se veía el enjambre de..."	"abejas"	"moscas"	"almejas"	"phrase_14.wav"		$VERDE		"Solicitado congruente";
	16	"La ropa de invierno está dentro del..."	"armario"	"verano"	"estuario"	"phrase_15.wav"		$VERDE		"Solicitado congruente";
	17	"El avión de Madrid aterrizó sobre la..."	"pista"	"plaza"	"silla"	"phrase_16.wav"		$VERDE		"Solicitado congruente";
	18	"Los molinos eólicos se mueven por el..."	"viento"	"trigo"	"peligro"	"phrase_17.wav"		$VERDE		"Solicitado congruente";
	19	"El oso asturiano se refugió en una..."	"cueva"	"caseta"	"lámina"	"phrase_18.wav"		$VERDE		"Solicitado congruente";
	20	"En el cementerio se ven flores en las..."	"tumbas"	"lápidas"	"monedas"	"phrase_19.wav"		$VERDE		"Solicitado congruente";
	21	"Me gusta el olor de la hierba recién..."	"cortada"	"quemada"	"escuchada"	"phrase_20.wav"		$ROJO		"Solicitado incongruente";
	22	"Los almendros florecen en la..."	"primavera"	"almendra"	"cornisa"	"phrase_21.wav"		$ROJO		"Solicitado incongruente";
	23	"La novia olió el frasco del..."	"perfume"	"vinagre"	"charco"	"phrase_22.wav"		$ROJO		"Solicitado incongruente";
	24	"Las nubes oscuras descargaron la..."	"lluvia"	"niebla"	"cantera"	"phrase_23.wav"		$ROJO		"Solicitado incongruente";
	25	"Se despertó al sonar la alarma del..."	"despertador"	"cronómetro"	"encendedor"	"phrase_24.wav"		$ROJO		"Solicitado incongruente";
	26	"Un gran crucero está atracado en el..."	"puerto"	"malecón"	"camión"	"phrase_25.wav"		$ROJO		"Solicitado incongruente";
	27	"En el puerto suben la carga con una enorme... "	"grúa "	"polea"	"coleta"	"phrase_26.wav"		$ROJO		"Solicitado incongruente";
	28	"Hay un trampolín muy alto en la..."	"piscina"	"playa"	"cocina"	"phrase_27.wav"		$ROJO		"Solicitado incongruente";
	29	"Los coches se paran ante el semáforo en..."	"rojo"	"color"	"dolor"	"phrase_28.wav"		$ROJO		"Solicitado incongruente";
	30	"En el árbol de navidad se iluminaron las "	"luces"	"calles"	"muelas"	"phrase_29.wav"		$ROJO		"Solicitado incongruente";
	31	"La luz del faro se enciende por la ..."	"noche"	"mañana"	"canción"	"phrase_30.wav"		$ROJO		"Solicitado incongruente";
	32	"Tras el concierto se oyeron los aplausos del..."	"público"	"músico"	"libro"	"phrase_31.wav"		$ROJO		"Solicitado incongruente";
	33	"En Japón los edificios temblaron por el..."	"terremoto"	"tsunami"	"delfín"	"phrase_32.wav"		$ROJO		"Solicitado incongruente";
	34	"Los ladrones oyeron las sirenas de la..."	"policía"	"ambulancia"	"calima"	"phrase_33.wav"		$ROJO		"Solicitado incongruente";
	35	"Por sequía los pantanos tienen poca..."	"agua"	"humedad"	"cultura"	"phrase_34.wav"		$ROJO		"Solicitado incongruente";
	36	"En la granja se oye el mugido de las..."	"vacas"	"cabras"	"pulgas"	"phrase_35.wav"		$ROJO		"Solicitado incongruente";
	37	"Para bajar peso hay que seguir una..."	"dieta"	"grasa"	"cabeza"	"phrase_36.wav"		$ROJO		"Solicitado incongruente";
	38	"Por la noche se oye el aullar de los..."	"lobos"	"perros"	"platos"	"phrase_37.wav"		$ROJO		"Solicitado incongruente";
	39	"El niño se rió al hacerle..."	"cosquillas"	"muecas"	"bicicletas"	"phrase_38.wav"		$ROJO		"Solicitado incongruente";
	40	"La señora lleva un collar alrededor del..."	"cuello"	"joyero"	"perchero"	"phrase_39.wav"		$ROJO		"Solicitado incongruente";
	41	"La costurera cortó un pedazo de..."	"tela"	"camisa"	"palmera"	"phrase_40.wav"		$ROJO		"Solicitado incongruente";
	42	"En la manicura le pintaron las..."	"uñas"	"manos"	"ranas"	"phrase_41.wav"		$VERDE		"Solicitado congruente";
	43	"Puso leña en la chimenea y encendió el..."	"fuego"	"cigarro"	"cuento"	"phrase_42.wav"		$VERDE		"Solicitado congruente";
	44	"En la bolera fue el primero en lanzar los..."	"bolos"	"palos"	"cánticos"	"phrase_43.wav"		$VERDE		"Solicitado congruente";
	45	"Abrió el periódico para leer las..."	"noticias"	"esquelas"	"castañas"	"phrase_44.wav"		$VERDE		"Solicitado congruente";
	46	"El cartero repartía las cartas en los..."	"buzones"	"sellos"	"cerebros"	"phrase_45.wav"		$VERDE		"Solicitado congruente";
	47	"Como tenia las manos frías se puso los..."	"guantes"	"gorros"	"mares"	"phrase_46.wav"		$VERDE		"Solicitado congruente";
	48	"En la orilla del rio la niña lanzó una..."	"piedra"	"arena"	"corbata"	"phrase_47.wav"		$VERDE		"Solicitado congruente";
	49	"Se remangó las mangas de la..."	"camisa"	"bata"	"flauta"	"phrase_48.wav"		$VERDE		"Solicitado congruente";
	50	"El camarero extendió el mantel sobre la..."	"mesa"	"cena"	"reja"	"phrase_49.wav"		$VERDE		"Solicitado congruente";
	51	"En la sala de espera hojeó una..."	"revista"	"carpeta"	"pradera"	"phrase_50.wav"		$VERDE		"Solicitado congruente";
	52	"La peluquera me cortó el..."	"pelo"	"corte"	"reloj"	"phrase_51.wav"		$VERDE		"Solicitado congruente";
	53	"El pasajero va arrastrando la..."	"maleta"	"cabina"	"escalera"	"phrase_52.wav"		$VERDE		"Solicitado congruente";
	54	"El carpintero está lijando un pedazo de..."	"madera"	"mueble"	"florero"	"phrase_53.wav"		$VERDE		"Solicitado congruente";
	55	"El alpinista se aseguró anudando la..."	"cuerda"	"montaña"	"cacerola"	"phrase_54.wav"		$VERDE		"Solicitado congruente";
	56	"Al salir de la ducha se secó con la..."	"toalla"	"manta"	"maceta"	"phrase_55.wav"		$VERDE		"Solicitado congruente";
	57	"El zapatero puso suelas nuevas a los..."	"zapatos"	"cordones"	"móviles"	"phrase_56.wav"		$VERDE		"Solicitado congruente";
	58	"Sacó las bebidas frías de la..."	"nevera"	"fuente"	"rueda"	"phrase_57.wav"		$VERDE		"Solicitado congruente";
	59	"El atleta forzudo está levantando las..."	"pesas"	"rocas"	"mirillas"	"phrase_58.wav"		$VERDE		"Solicitado congruente";
	60	"La baloncestista lanzó el balón a la..."	"canasta"	"bolsa"	"sandalia"	"phrase_59.wav"		$VERDE		"Solicitado congruente";
	61	"Para hacer una tortilla batió los..."	"huevos"	"batidos"	"botones"	"phrase_60.wav"		$VERDE		"Solicitado congruente";
	62	"El niño recortó un dibujo con la..."	"tijera"	"navaja"	"acera"	"phrase_61.wav"		$ROJO		"Solicitado incongruente";
	63	"El jinete tiró de las riendas del ..."	"caballo"	"burro"	"planeta"	"phrase_62.wav"		$ROJO		"Solicitado incongruente";
	64	"El cazador disparó al conejo con la..."	"escopeta"	"carpeta"	"cabaña"	"phrase_63.wav"		$ROJO		"Solicitado incongruente";
	65	"La empleada barrió la casa con la..."	"escoba"	"fregona"	"espinaca"	"phrase_64.wav"		$ROJO		"Solicitado incongruente";
	66	"El pianista tocó las teclas del..."	"piano"	"violín"	"jersey"	"phrase_65.wav"		$ROJO		"Solicitado incongruente";
	67	"En la lámpara enroscó una..."	"bombilla"	"cerilla"	"camisa"	"phrase_66.wav"		$ROJO		"Solicitado incongruente";
	68	"La cocinera sacó el pollo asado del..."	"horno"	"fogón"	"museo"	"phrase_67.wav"		$ROJO		"Solicitado incongruente";
	69	"El jardinero estaba regando las..."	"plantas"	"coles"	"cucharas"	"phrase_68.wav"		$ROJO		"Solicitado incongruente";
	70	"Metió la ropa sucia en la..."	"lavadora"	"secadora"	"impresora"	"phrase_69.wav"		$ROJO		"Solicitado incongruente";
	71	"Un carterista le robó la..."	"cartera"	"cadena"	"cama"	"phrase_70.wav"		$ROJO		"Solicitado incongruente";
	72	"En la parrilla del asador puso toda la..."	"carne"	"salsa"	"bañera"	"phrase_71.wav"		$ROJO		"Solicitado incongruente";
	73	"Se puso gafas de sol para proteger los..."	"ojos"	"cristales"	"montes"	"phrase_72.wav"		$ROJO		"Solicitado incongruente";
	74	"El decorador colgó en la pared un..."	"cuadro"	"marco"	"girasol"	"phrase_73.wav"		$ROJO		"Solicitado incongruente";
	75	"Untó la mantequilla en la tostada con un..."	"cuchillo "	"tenedor"	"cortina"	"phrase_74.wav"		$ROJO		"Solicitado incongruente";
	76	"Los niños juegan en el parque al salir del..."	"colegio"	"instituto"	"bocadillo"	"phrase_75.wav"		$ROJO		"Solicitado incongruente";
	77	"El montañero se calzó las..."	"botas"	"cholas"	"tazas"	"phrase_76.wav"		$ROJO		"Solicitado incongruente";
	78	"El paracaidista abrió el..."	"paracaídas"	"piloto"	"cajón"	"phrase_77.wav"		$ROJO		"Solicitado incongruente";
	79	"El pintor mezcló en la paleta los..."	"colores"	"óleos"	"camiones"	"phrase_78.wav"		$ROJO		"Solicitado incongruente";
	80	"El niño borró el dibujo con la..."	"goma"	"libreta"	"aguja"	"phrase_79.wav"		$ROJO		"Solicitado incongruente";
	81	"En la noche clara brillaba la..."	"luna"	"farola"	"manta"	"phrase_00.wav"		$ROJO		"Solicitado incongruente";
	82	"En el observatorio astronómico hay un..."	"telescopio"	"microscopio"	"dinosaurio"	"phrase_01.wav"		$ROJO		"Solicitado incongruente";
	83	"El delincuente ya está encerrado en la..."	"cárcel"	"comisaría"	"caricia"	"phrase_02.wav"		$ROJO		"Solicitado incongruente";
	84	"En el zoo se escuchó el rugido del..."	"león"	"cebra"	"carro"	"phrase_03.wav"		$ROJO		"Solicitado incongruente";
	85	"El huracán arrancó las tejas del..."	"tejado"	"pueblo"	"bolso"	"phrase_04.wav"		$ROJO		"Solicitado incongruente";
	86	"En los tejados hay paneles..."	"solares"	"lunares"	"acuáticos"	"phrase_05.wav"		$ROJO		"Solicitado incongruente";
	87	"En el corral se oía el cacareo de las..."	"gallinas"	"gaviotas"	"melenas"	"phrase_06.wav"		$ROJO		"Solicitado incongruente";
	88	"El pastor vio a un lobo llevándose una..."	"oveja"	"lana"	"palma"	"phrase_07.wav"		$ROJO		"Solicitado incongruente";
	89	"En la fachada del palacio ondeaban las..."	"banderas"	"torres"	"meriendas"	"phrase_08.wav"		$ROJO		"Solicitado incongruente";
	90	"En el aeropuerto se han cancelado los..."	"vuelos"	"anuncios"	"amigos"	"phrase_09.wav"		$ROJO		"Solicitado incongruente";
	91	"Las pistas de esquí se han cubierto de..."	"nieve"	"esquís"	"pintura"	"phrase_10.wav"		$ROJO		"Solicitado incongruente";
	92	"Sigo viendo películas de indios y ..."	"vaqueros"	"duelos"	"quioscos"	"phrase_11.wav"		$ROJO		"Solicitado incongruente";
	93	"Con la emoción notó los latidos de su..."	"corazón"	"arteria"	"bufanda"	"phrase_12.wav"		$ROJO		"Solicitado incongruente";
	94	"La noche de San Juan se huele el humo de las..."	"hogueras"	"llamas"	"trompetas"	"phrase_13.wav"		$ROJO		"Solicitado incongruente";
	95	"Junto a la colmena se veía el enjambre de..."	"abejas"	"moscas"	"almejas"	"phrase_14.wav"		$ROJO		"Solicitado incongruente";
	96	"La ropa de invierno está dentro del..."	"armario"	"verano"	"estuario"	"phrase_15.wav"		$ROJO		"Solicitado incongruente";
	97	"El avión de Madrid aterrizó sobre la..."	"pista"	"plaza"	"silla"	"phrase_16.wav"		$ROJO		"Solicitado incongruente";
	98	"Los molinos eólicos se mueven por el..."	"viento"	"trigo"	"peligro"	"phrase_17.wav"		$ROJO		"Solicitado incongruente";
	99	"El oso asturiano se refugió en una..."	"cueva"	"caseta"	"lámina"	"phrase_18.wav"		$ROJO		"Solicitado incongruente";
	100	"En el cementerio se ven flores en las..."	"tumbas"	"lápidas"	"monedas"	"phrase_19.wav"		$ROJO		"Solicitado incongruente";
	101	"Me gusta el olor de la hierba recién..."	"cortada"	"quemada"	"escuchada"	"phrase_20.wav"		$VERDE		"Solicitado congruente";
	102	"Los almendros florecen en la..."	"primavera"	"almendra"	"cornisa"	"phrase_21.wav"		$VERDE		"Solicitado congruente";
	103	"La novia olió el frasco del..."	"perfume"	"vinagre"	"charco"	"phrase_22.wav"		$VERDE		"Solicitado congruente";
	104	"Las nubes oscuras descargaron la..."	"lluvia"	"niebla"	"cantera"	"phrase_23.wav"		$VERDE		"Solicitado congruente";
	105	"Se despertó al sonar la alarma del..."	"despertador"	"cronómetro"	"encendedor"	"phrase_24.wav"		$VERDE		"Solicitado congruente";
	106	"Un gran crucero está atracado en el..."	"puerto"	"malecón"	"camión"	"phrase_25.wav"		$VERDE		"Solicitado congruente";
	107	"En el puerto suben la carga con una enorme... "	"grúa "	"polea"	"coleta"	"phrase_26.wav"		$VERDE		"Solicitado congruente";
	108	"Hay un trampolín muy alto en la..."	"piscina"	"playa"	"cocina"	"phrase_27.wav"		$VERDE		"Solicitado congruente";
	109	"Los coches se paran ante el semáforo en..."	"rojo"	"color"	"dolor"	"phrase_28.wav"		$VERDE		"Solicitado congruente";
	110	"En el árbol de navidad se iluminaron las "	"luces"	"calles"	"muelas"	"phrase_29.wav"		$VERDE		"Solicitado congruente";
	111	"La luz del faro se enciende por la ..."	"noche"	"mañana"	"canción"	"phrase_30.wav"		$VERDE		"Solicitado congruente";
	112	"Tras el concierto se oyeron los aplausos del..."	"público"	"músico"	"libro"	"phrase_31.wav"		$VERDE		"Solicitado congruente";
	113	"En Japón los edificios temblaron por el..."	"terremoto"	"tsunami"	"delfín"	"phrase_32.wav"		$VERDE		"Solicitado congruente";
	114	"Los ladrones oyeron las sirenas de la..."	"policía"	"ambulancia"	"calima"	"phrase_33.wav"		$VERDE		"Solicitado congruente";
	115	"Por sequía los pantanos tienen poca..."	"agua"	"humedad"	"cultura"	"phrase_34.wav"		$VERDE		"Solicitado congruente";
	116	"En la granja se oye el mugido de las..."	"vacas"	"cabras"	"pulgas"	"phrase_35.wav"		$VERDE		"Solicitado congruente";
	117	"Para bajar peso hay que seguir una..."	"dieta"	"grasa"	"cabeza"	"phrase_36.wav"		$VERDE		"Solicitado congruente";
	118	"Por la noche se oye el aullar de los..."	"lobos"	"perros"	"platos"	"phrase_37.wav"		$VERDE		"Solicitado congruente";
	119	"El niño se rió al hacerle..."	"cosquillas"	"muecas"	"bicicletas"	"phrase_38.wav"		$VERDE		"Solicitado congruente";
	120	"La señora lleva un collar alrededor del..."	"cuello"	"joyero"	"perchero"	"phrase_39.wav"		$VERDE		"Solicitado congruente";
	121	"La costurera cortó un pedazo de..."	"tela"	"camisa"	"palmera"	"phrase_40.wav"		$ROJO		"Solicitado incongruente";
	122	"En la manicura le pintaron las..."	"uñas"	"manos"	"ranas"	"phrase_41.wav"		$ROJO		"Solicitado incongruente";
	123	"Puso leña en la chimenea y encendió el..."	"fuego"	"cigarro"	"cuento"	"phrase_42.wav"		$ROJO		"Solicitado incongruente";
	124	"En la bolera fue el primero en lanzar los..."	"bolos"	"palos"	"cánticos"	"phrase_43.wav"		$ROJO		"Solicitado incongruente";
	125	"Abrió el periódico para leer las..."	"noticias"	"esquelas"	"castañas"	"phrase_44.wav"		$ROJO		"Solicitado incongruente";
	126	"El cartero repartía las cartas en los..."	"buzones"	"sellos"	"cerebros"	"phrase_45.wav"		$ROJO		"Solicitado incongruente";
	127	"Como tenia las manos frías se puso los..."	"guantes"	"gorros"	"mares"	"phrase_46.wav"		$ROJO		"Solicitado incongruente";
	128	"En la orilla del rio la niña lanzó una..."	"piedra"	"arena"	"corbata"	"phrase_47.wav"		$ROJO		"Solicitado incongruente";
	129	"Se remangó las mangas de la..."	"camisa"	"bata"	"flauta"	"phrase_48.wav"		$ROJO		"Solicitado incongruente";
	130	"El camarero extendió el mantel sobre la..."	"mesa"	"cena"	"reja"	"phrase_49.wav"		$ROJO		"Solicitado incongruente";
	131	"En la sala de espera hojeó una..."	"revista"	"carpeta"	"pradera"	"phrase_50.wav"		$ROJO		"Solicitado incongruente";
	132	"La peluquera me cortó el..."	"pelo"	"corte"	"reloj"	"phrase_51.wav"		$ROJO		"Solicitado incongruente";
	133	"El pasajero va arrastrando la..."	"maleta"	"cabina"	"escalera"	"phrase_52.wav"		$ROJO		"Solicitado incongruente";
	134	"El carpintero está lijando un pedazo de..."	"madera"	"mueble"	"florero"	"phrase_53.wav"		$ROJO		"Solicitado incongruente";
	135	"El alpinista se aseguró anudando la..."	"cuerda"	"montaña"	"cacerola"	"phrase_54.wav"		$ROJO		"Solicitado incongruente";
	136	"Al salir de la ducha se secó con la..."	"toalla"	"manta"	"maceta"	"phrase_55.wav"		$ROJO		"Solicitado incongruente";
	137	"El zapatero puso suelas nuevas a los..."	"zapatos"	"cordones"	"móviles"	"phrase_56.wav"		$ROJO		"Solicitado incongruente";
	138	"Sacó las bebidas frías de la..."	"nevera"	"fuente"	"rueda"	"phrase_57.wav"		$ROJO		"Solicitado incongruente";
	139	"El atleta forzudo está levantando las..."	"pesas"	"rocas"	"mirillas"	"phrase_58.wav"		$ROJO		"Solicitado incongruente";
	140	"La baloncestista lanzó el balón a la..."	"canasta"	"bolsa"	"sandalia"	"phrase_59.wav"		$ROJO		"Solicitado incongruente";
	141	"Para hacer una tortilla batió los..."	"huevos"	"batidos"	"botones"	"phrase_60.wav"		$VERDE		"Solicitado congruente";
	142	"El niño recortó un dibujo con la..."	"tijera"	"navaja"	"acera"	"phrase_61.wav"		$VERDE		"Solicitado congruente";
	143	"El jinete tiró de las riendas del ..."	"caballo"	"burro"	"planeta"	"phrase_62.wav"		$VERDE		"Solicitado congruente";
	144	"El cazador disparó al conejo con la..."	"escopeta"	"carpeta"	"cabaña"	"phrase_63.wav"		$VERDE		"Solicitado congruente";
	145	"La empleada barrió la casa con la..."	"escoba"	"fregona"	"espinaca"	"phrase_64.wav"		$VERDE		"Solicitado congruente";
	146	"El pianista tocó las teclas del..."	"piano"	"violín"	"jersey"	"phrase_65.wav"		$VERDE		"Solicitado congruente";
	147	"En la lámpara enroscó una..."	"bombilla"	"cerilla"	"camisa"	"phrase_66.wav"		$VERDE		"Solicitado congruente";
	148	"La cocinera sacó el pollo asado del..."	"horno"	"fogón"	"museo"	"phrase_67.wav"		$VERDE		"Solicitado congruente";
	149	"El jardinero estaba regando las..."	"plantas"	"coles"	"cucharas"	"phrase_68.wav"		$VERDE		"Solicitado congruente";
	150	"Metió la ropa sucia en la..."	"lavadora"	"secadora"	"impresora"	"phrase_69.wav"		$VERDE		"Solicitado congruente";
	151	"Un carterista le robó la..."	"cartera"	"cadena"	"cama"	"phrase_70.wav"		$VERDE		"Solicitado congruente";
	152	"En la parrilla del asador puso toda la..."	"carne"	"salsa"	"bañera"	"phrase_71.wav"		$VERDE		"Solicitado congruente";
	153	"Se puso gafas de sol para proteger los..."	"ojos"	"cristales"	"montes"	"phrase_72.wav"		$VERDE		"Solicitado congruente";
	154	"El decorador colgó en la pared un..."	"cuadro"	"marco"	"girasol"	"phrase_73.wav"		$VERDE		"Solicitado congruente";
	155	"Untó la mantequilla en la tostada con un..."	"cuchillo "	"tenedor"	"cortina"	"phrase_74.wav"		$VERDE		"Solicitado congruente";
	156	"Los niños juegan en el parque al salir del..."	"colegio"	"instituto"	"bocadillo"	"phrase_75.wav"		$VERDE		"Solicitado congruente";
	157	"El montañero se calzó las..."	"botas"	"cholas"	"tazas"	"phrase_76.wav"		$VERDE		"Solicitado congruente";
	158	"El paracaidista abrió el..."	"paracaídas"	"piloto"	"cajón"	"phrase_77.wav"		$VERDE		"Solicitado congruente";
	159	"El pintor mezcló en la paleta los..."	"colores"	"óleos"	"camiones"	"phrase_78.wav"		$VERDE		"Solicitado congruente";
	160	"El niño borró el dibujo con la..."	"goma"	"libreta"	"aguja"	"phrase_79.wav"		$VERDE		"Solicitado congruente";
};

begin_pcl;
int P_DUMMY = int(PRIMER_PULSO_DESPUES_DUMMY_MENOS_1_TEXT.caption()) ; 
#int pulse_number = P_DUMMY;
int pulse_number = 0;

### Con esta rutina, el pulso 0 correspondería al primer pulso de la máquina
sub wait_for_pulse ( int pulse_num )
begin
   loop until pulse_manager.main_pulse_count() > pulse_num
   begin
   end;
end;


## arrays de índices para barajarlos
int N_TRIAL_A = 80; ## control de loop de asignación
int N_TRIAL_P = 80; ## N_TRIAL_O  ## control de loop de presentación
int N_TR = int(N_TR_TEXT.caption()) ; 
int N_NUM_BLO = 10;
int N_BLO_EVE = 2*N_TRIAL_P / N_NUM_BLO;
int N_NUM_BLO_2 = N_NUM_BLO / 2;
int N_PUL_DESCANSO = 5;
int  ik;
bool descanso;

array <int> ix_trial_1[N_TRIAL_A];
array <int> ix_trial_2[N_TRIAL_A];


loop
	int ix = 1
until
	ix > N_TRIAL_A
begin
	ix_trial_1[ix] = ix;
	ix_trial_2[ix] = N_TRIAL_A + ix;
	ix = ix + 1;
end;

ix_trial_1.shuffle();
ix_trial_2.shuffle();
descanso = false;

esperando_trigger_fmri.present();


## Presentación de primer bloque de eventos.
## La variable de presentation "trials" contiene la lista ordenada de los trials sin nombre.
ik = 1;
#
# 5 bloques, 5 descansos
#
loop
	int ix = 1
until
	ix > N_NUM_BLO_2
begin
	loop
		int iy=1
	until
		iy > N_BLO_EVE
	begin
		wait_for_pulse (pulse_number);
		if (descanso) then 
			logfile.add_event_entry("Fin_Descanso");
			descanso = false;
		end;
		pulse_number = pulse_number + N_TR; 
		trials[ix_trial_1[ik]].present();
		Cruz.present();
		ik = ik + 1;
		iy = iy + 1;
	end;
	
	loop
		int iy=1
	until
		iy > N_PUL_DESCANSO
	begin
		wait_for_pulse (pulse_number);
		if (!descanso) then 
			logfile.add_event_entry("Comienzo_Descanso");
			descanso = true;
		end;
		pulse_number = pulse_number + N_TR; 
		Cruz.present();
		iy = iy + 1;
	end;
	ix = ix + 1;
end;

## Presentación de segundo bloque de eventos
## La variable de presentation "trials" contiene la lista ordenada de los trials sin nombre.
#
# 4 bloques, 4 descansos
#
ik = 1;

loop
	int ix = 1
until
	ix > ( N_NUM_BLO_2 - 1 )
begin
	loop
		int iy=1
	until
		iy > N_BLO_EVE
	begin
		wait_for_pulse (pulse_number);
		if (descanso) then 
			logfile.add_event_entry("Fin_Descanso");
			descanso = false;
		end;
		pulse_number = pulse_number + N_TR; 
		trials[ix_trial_2[ik]].present();
		Cruz.present();
		ik = ik + 1;
		iy = iy + 1;
	end;
	
	loop
		int iy=1
	until
		iy > N_PUL_DESCANSO
	begin
		wait_for_pulse (pulse_number);
		if (!descanso) then 
			logfile.add_event_entry("Comienzo_Descanso");
			descanso = true;
		end;
		pulse_number = pulse_number + N_TR; 
		Cruz.present();
	   iy = iy + 1;
	end;

	ix = ix + 1;
end;

#
# Último bloque
#
loop
	int iy=1
until
	iy > N_BLO_EVE
begin
	wait_for_pulse (pulse_number);
	if (descanso) then 
		logfile.add_event_entry("Fin_Descanso");
		descanso = false;
	end;
	pulse_number = pulse_number + N_TR; 
	trials[ix_trial_2[ik]].present();
	Cruz.present();
	ik = ik + 1;
	iy = iy + 1;
end;


### Espera de fin trial (5 pulsos = 10 segundos más)
Cruz.present();
wait_for_pulse (pulse_number);
logfile.add_event_entry("Fin_Presentacion");

#### Espera de fin de protocolo actual (último pulso 1044)
loop
	int iy=1
until
	iy >= 18
begin
	pulse_number = pulse_number + 1; 
	wait_for_pulse (pulse_number);
	Cruz.present();
	iy = iy + 1;
end;





