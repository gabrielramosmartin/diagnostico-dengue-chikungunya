% ============================================================
% SISTEMA EXPERTO PARA DIAGNÓSTICO DE DENGUE Y CHIKUNGUNYA
% ============================================================

:- dynamic sintoma_paciente/1.

% ============================================================
% BASE DE CONOCIMIENTOS - SÍNTOMAS
% ============================================================

% Síntomas comunes a ambas enfermedades
sintoma(fiebre_alta).
sintoma(dolor_cabeza).
sintoma(dolor_muscular).
sintoma(fatiga).
sintoma(nauseas).
sintoma(vomitos).

% Síntomas más específicos de Dengue
sintoma(dolor_detras_ojos).
sintoma(sarpullido).
sintoma(sangrado_encias).
sintoma(sangrado_nariz).
sintoma(dolor_abdominal_intenso).
sintoma(vomito_persistente).
sintoma(acumulacion_liquidos).

% Síntomas más específicos de Chikungunya
sintoma(dolor_articulaciones_intenso).
sintoma(hinchazon_articulaciones).
sintoma(rigidez_matutina).
sintoma(dolor_articulaciones_prolongado).

% ============================================================
% REGLAS DE DIAGNÓSTICO
% ============================================================

% Diagnóstico de Dengue
tiene_dengue :-
    sintoma_paciente(fiebre_alta),
    sintoma_paciente(dolor_cabeza),
    (sintoma_paciente(dolor_detras_ojos);
     sintoma_paciente(dolor_muscular)),
    contar_sintomas_dengue(Cuenta),
    Cuenta >= 3.

% Diagnóstico de Chikungunya
tiene_chikungunya :-
    sintoma_paciente(fiebre_alta),
    sintoma_paciente(dolor_articulaciones_intenso),
    (sintoma_paciente(hinchazon_articulaciones);
     sintoma_paciente(rigidez_matutina)),
    contar_sintomas_chikungunya(Cuenta),
    Cuenta >= 3.

% Diagnóstico de Dengue Grave
tiene_dengue_grave :-
    tiene_dengue,
    (sintoma_paciente(dolor_abdominal_intenso);
     sintoma_paciente(vomito_persistente);
     sintoma_paciente(sangrado_encias);
     sintoma_paciente(sangrado_nariz);
     sintoma_paciente(acumulacion_liquidos)).

% ============================================================
% CONTADORES DE SÍNTOMAS
% ============================================================

contar_sintomas_dengue(Cuenta) :-
    findall(S, (sintoma_dengue(S), sintoma_paciente(S)), Lista),
    length(Lista, Cuenta).

contar_sintomas_chikungunya(Cuenta) :-
    findall(S, (sintoma_chikungunya(S), sintoma_paciente(S)), Lista),
    length(Lista, Cuenta).

% Síntomas característicos de Dengue
sintoma_dengue(fiebre_alta).
sintoma_dengue(dolor_cabeza).
sintoma_dengue(dolor_detras_ojos).
sintoma_dengue(dolor_muscular).
sintoma_dengue(sarpullido).
sintoma_dengue(nauseas).
sintoma_dengue(vomitos).

% Síntomas característicos de Chikungunya
sintoma_chikungunya(fiebre_alta).
sintoma_chikungunya(dolor_articulaciones_intenso).
sintoma_chikungunya(hinchazon_articulaciones).
sintoma_chikungunya(dolor_cabeza).
sintoma_chikungunya(rigidez_matutina).
sintoma_chikungunya(fatiga).
sintoma_chikungunya(sarpullido).

% ============================================================
% TRATAMIENTOS
% ============================================================

% Tratamiento para Dengue
tratamiento_dengue :-
    write('=== TRATAMIENTO PARA DENGUE ==='), nl,
    write('1. Reposo absoluto en cama'), nl,
    write('2. Hidratación abundante (agua, sueros orales)'), nl,
    write('3. Paracetamol para fiebre y dolor (NO aspirina ni ibuprofeno)'), nl,
    write('4. Monitorear signos de alarma'), nl,
    write('5. Control médico diario'), nl,
    write('6. Dieta líquida y blanda'), nl, nl.

% Tratamiento para Dengue Grave
tratamiento_dengue_grave :-
    write('=== ¡ATENCIÓN! DENGUE GRAVE - ACUDIR INMEDIATAMENTE A EMERGENCIAS ==='), nl,
    write('SIGNOS DE ALARMA PRESENTES'), nl,
    write('- Requiere hospitalización inmediata'), nl,
    write('- Hidratación intravenosa'), nl,
    write('- Monitoreo constante de signos vitales'), nl,
    write('- Posible transfusión sanguínea'), nl,
    write('- NO AUTOMEDICARSE'), nl, nl.

% Tratamiento para Chikungunya
tratamiento_chikungunya :-
    write('=== TRATAMIENTO PARA CHIKUNGUNYA ==='), nl,
    write('1. Reposo durante la fase aguda'), nl,
    write('2. Hidratación abundante'), nl,
    write('3. Paracetamol para fiebre y dolor'), nl,
    write('4. Antiinflamatorios no esteroideos (bajo supervisión médica)'), nl,
    write('5. Compresas frías en articulaciones inflamadas'), nl,
    write('6. Fisioterapia en fase de recuperación'), nl,
    write('7. Ejercicios suaves después de la fase aguda'), nl, nl.

% ============================================================
% RECOMENDACIONES GENERALES
% ============================================================

recomendaciones_generales :-
    write('=== RECOMENDACIONES GENERALES ==='), nl,
    write('- Consultar con un médico para confirmación del diagnóstico'), nl,
    write('- Realizar pruebas de laboratorio (PCR o serología)'), nl,
    write('- Evitar automedicación'), nl,
    write('- Protegerse de mosquitos para evitar contagio a otros'), nl,
    write('- Eliminar criaderos de mosquitos en casa'), nl, nl.

% ============================================================
% INTERFAZ DE USUARIO
% ============================================================

iniciar :-
    write('============================================'), nl,
    write('SISTEMA DE DIAGNÓSTICO'), nl,
    write('DENGUE Y CHIKUNGUNYA'), nl,
    write('============================================'), nl, nl,
    limpiar_sintomas,
    preguntar_sintomas,
    diagnosticar.

limpiar_sintomas :-
    retractall(sintoma_paciente(_)).

preguntar_sintomas :-
    write('Responda SI o NO a las siguientes preguntas:'), nl, nl,
    preguntar(fiebre_alta, '¿Tiene fiebre alta (mayor a 38.5°C)?'),
    preguntar(dolor_cabeza, '¿Tiene dolor de cabeza?'),
    preguntar(dolor_detras_ojos, '¿Tiene dolor detrás de los ojos?'),
    preguntar(dolor_muscular, '¿Tiene dolor muscular?'),
    preguntar(dolor_articulaciones_intenso, '¿Tiene dolor intenso en las articulaciones?'),
    preguntar(hinchazon_articulaciones, '¿Tiene hinchazón en las articulaciones?'),
    preguntar(rigidez_matutina, '¿Tiene rigidez articular por las mañanas?'),
    preguntar(sarpullido, '¿Tiene sarpullido o erupciones en la piel?'),
    preguntar(nauseas, '¿Tiene náuseas?'),
    preguntar(vomitos, '¿Tiene vómitos?'),
    preguntar(dolor_abdominal_intenso, '¿Tiene dolor abdominal intenso?'),
    preguntar(vomito_persistente, '¿Tiene vómitos persistentes?'),
    preguntar(sangrado_encias, '¿Tiene sangrado de encías?'),
    preguntar(sangrado_nariz, '¿Tiene sangrado nasal?'),
    preguntar(acumulacion_liquidos, '¿Nota acumulación de líquidos (abdomen, piernas)?'),
    preguntar(fatiga, '¿Tiene fatiga extrema?').

preguntar(Sintoma, Pregunta) :-
    write(Pregunta), write(' '),
    read(Respuesta),
    (Respuesta = si -> assertz(sintoma_paciente(Sintoma)) ; true).

diagnosticar :-
    nl,
    write('============================================'), nl,
    write('RESULTADO DEL DIAGNÓSTICO'), nl,
    write('============================================'), nl, nl,
    (tiene_dengue_grave ->
        write('DIAGNÓSTICO: DENGUE GRAVE'), nl, nl,
        tratamiento_dengue_grave,
        recomendaciones_generales
    ;
    tiene_dengue ->
        write('DIAGNÓSTICO: DENGUE'), nl, nl,
        tratamiento_dengue,
        recomendaciones_generales
    ;
    tiene_chikungunya ->
        write('DIAGNÓSTICO: CHIKUNGUNYA'), nl, nl,
        tratamiento_chikungunya,
        recomendaciones_generales
    ;
        write('No se pudo determinar un diagnóstico definitivo.'), nl,
        write('Los síntomas no coinciden claramente con Dengue o Chikungunya.'), nl,
        write('RECOMENDACIÓN: Consulte con un médico para evaluación completa.'), nl, nl
    ).

% ============================================================
% CONSULTAS ÚTILES
% ============================================================

% Listar todos los síntomas del paciente
sintomas_registrados :-
    write('Síntomas registrados del paciente:'), nl,
    sintoma_paciente(S),
    write('- '), write(S), nl,
    fail.
sintomas_registrados.

% ============================================================
% INSTRUCCIONES DE USO
% ============================================================

ayuda :-
    write('============================================'), nl,
    write('INSTRUCCIONES DE USO'), nl,
    write('============================================'), nl,
    write('1. Ejecute: iniciar.'), nl,
    write('2. Responda las preguntas con: si. o no.'), nl,
    write('3. El sistema mostrará el diagnóstico y tratamiento'), nl, nl,
    write('Otras consultas útiles:'), nl,
    write('- sintomas_registrados. (ver síntomas ingresados)'), nl,
    write('- ayuda. (mostrar esta ayuda)'), nl, nl.

% Mostrar ayuda al cargar el programa
:- write('Bienvenido al Sistema de Diagnóstico de Dengue y Chikungunya'), nl,
   write('Escriba "iniciar." para comenzar o "ayuda." para ver instrucciones'), nl, nl.