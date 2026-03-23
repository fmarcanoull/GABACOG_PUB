function verificarLogGABACOG (filename)
% Script para calcular intervalos de tiempo entre eventos "Cruz" y generar
% una tabla de salida con la línea de origen en el archivo y otros datos.

resultado = regexp(filename, '(.*?)-Hayling', 'tokens', 'once');
outputFile = [resultado{:} '_CHECK.xlsx'];

% Cargar el archivo
%filename = 'ruta_al_archivo/GABAH_MMM_20240918-Hayling_10sg_v3-20240918-175904-KNCPV.log';
delimiter = '\t';
startRow = 6; % Saltar filas de encabezado

% Formato de cada línea en el archivo
formatSpec = '%s%s%s%s%f%f%f%f%f%f%s%s%f%[^\n\r]';

% Abrir archivo
fileID = fopen(filename, 'r');

% Leer datos del archivo
dataArray = textscan(fileID, formatSpec, 'Delimiter', delimiter, 'TextType', 'string', 'HeaderLines', startRow - 1, 'ReturnOnError', false, 'EndOfLine', '\r\n');

% Cerrar archivo
fclose(fileID);

% Extraer las columnas relevantes
Event_Type = dataArray{4}; % Columna de eventos
Time = dataArray{5};       % Columna de tiempo

% Número de línea en el archivo para cada evento
lineNumber = (startRow:length(Event_Type)+startRow-1)';

% Filtrar filas que contienen el evento "Cruz"
isCruz = strcmp(Event_Type, 'Cruz');
cruzTimes = Time(isCruz);
cruzLines = lineNumber(isCruz); % Líneas de los eventos "Cruz"

% Calcular los intervalos de tiempo entre eventos "Cruz"
timeDiff = diff([0; cruzTimes]); % La primera diferencia es 0
timeDiffSec = round(timeDiff / 10000, 2); % Convertir a segundos
deviationFrom10s = timeDiff - 100000; % Desviación respecto a 10s en décimas de milisegundo

% Crear tabla con el formato solicitado
Index = (1:length(cruzTimes))';
Event_Type_Cruz = repmat("Cruz", length(cruzTimes), 1);
T = table(Index, cruzLines, Event_Type_Cruz, timeDiff, timeDiffSec, deviationFrom10s, ...
    'VariableNames', {'Index', 'Source Line', 'Event Type', 'Time Difference', 'Time Difference (s)', 'Deviation from 10s (ms/10)'});

% Guardar la tabla en un archivo Excel
%outputFile = 'Time_Intervals_Between_Cruz_Events_with_Line_Info.xlsx';
writetable(T, outputFile);

% Mostrar mensaje de finalización
disp(['Archivo guardado como: ', outputFile]);
