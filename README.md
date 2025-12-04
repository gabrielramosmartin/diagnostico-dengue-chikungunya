# Sistema Experto para Diagnóstico de Dengue y Chikungunya

## 📋 Descripción del Proyecto

Sistema experto desarrollado en Prolog para el diagnóstico diferencial entre Dengue y Chikungunya basado en los síntomas reportados por el paciente. El sistema también proporciona recomendaciones de tratamiento según el diagnóstico determinado.

## 🎯 Objetivos de la Aplicación

### Objetivo General
Desarrollar un sistema experto en Prolog capaz de:
- Diagnosticar Dengue o Chikungunya mediante análisis de síntomas
- Diferenciar entre Dengue común y Dengue grave
- Proporcionar recomendaciones de tratamiento específicas para cada enfermedad

### Objetivos Específicos

1. *Recopilación de Síntomas*: 
   - Implementar un sistema interactivo de preguntas para capturar síntomas del paciente
   - Almacenar dinámicamente los síntomas reportados

2. *Diagnóstico Diferencial*:
   - Aplicar reglas lógicas para distinguir entre Dengue y Chikungunya
   - Identificar casos de Dengue grave que requieren atención inmediata
   - Manejar casos donde los síntomas no permiten un diagnóstico definitivo

3. *Recomendaciones Terapéuticas*:
   - Proporcionar tratamiento específico para Dengue
   - Proporcionar tratamiento específico para Chikungunya
   - Emitir alertas para casos graves que requieren hospitalización
   - Ofrecer recomendaciones generales de prevención

## 🔬 Fuentes Bibliográficas

### Información Médica y Síntomas

1. *Organización Mundial de la Salud (OMS)*
   - WHO. (2023). Dengue and severe dengue. https://www.who.int/news-room/fact-sheets/detail/dengue-and-severe-dengue
   - WHO. (2023). Chikungunya. https://www.who.int/news-room/fact-sheets/detail/chikungunya

2. *Centros para el Control y Prevención de Enfermedades (CDC)*
   - CDC. (2024). Dengue - Symptoms and Treatment. https://www.cdc.gov/dengue/symptoms/
   - CDC. (2024). Chikungunya Virus - Symptoms, Diagnosis, & Treatment. https://www.cdc.gov/chikungunya/

3. *Organización Panamericana de la Salud (OPS)*
   - PAHO. (2024). Dengue - Guías de atención. https://www.paho.org/es/temas/dengue
   - PAHO. (2024). Chikungunya. https://www.paho.org/es/temas/chikungunya

4. *Ministerios de Salud Pública*
   - Guías clínicas nacionales para el manejo de Dengue y Chikungunya
   - Protocolos de vigilancia epidemiológica

### Criterios de Diagnóstico

*Dengue - Criterios Clínicos:*
- Fiebre alta (39-40°C) de inicio súbito
- Dolor de cabeza intenso
- Dolor retroocular (detrás de los ojos)
- Dolores musculares y articulares
- Náuseas y vómitos
- Sarpullido
- *Signos de alarma*: dolor abdominal intenso, vómito persistente, sangrados, acumulación de líquidos

*Chikungunya - Criterios Clínicos:*
- Fiebre alta de inicio súbito
- Dolor articular intenso (principal característica diferenciadora)
- Hinchazón de articulaciones
- Rigidez articular matutina
- Dolor articular prolongado (puede durar meses)
- Dolor muscular
- Sarpullido

### Tratamientos Recomendados

*Fuentes de Tratamiento:*
- OMS. Guidelines for Treatment of Dengue
- CDC. Clinical Guidance for Dengue and Chikungunya
- Protocolos hospitalarios para manejo de casos graves

*Principios Terapéuticos:*
- *Dengue*: Hidratación, reposo, paracetamol, monitoreo de signos de alarma
- *Chikungunya*: Hidratación, reposo, manejo del dolor articular, fisioterapia
- *Contraindicaciones*: NO usar aspirina ni ibuprofeno en dengue (riesgo de sangrado)

## 🚀 Instalación y Uso

### Requisitos Previos
- SWI-Prolog instalado en el sistema
- Sistema operativo: Windows, Linux o macOS

### Instalación de SWI-Prolog

*Windows:*
bash
# Descargar desde: https://www.swi-prolog.org/download/stable


*Linux (Ubuntu/Debian):*
bash
sudo apt-get update
sudo apt-get install swi-prolog


*macOS:*
bash
brew install swi-prolog


### Ejecución del Programa

1. *Clonar el repositorio:*
bash
git clone https://github.com/[tu-usuario]/diagnostico-dengue-chikungunya.git
cd diagnostico-dengue-chikungunya


2. *Iniciar SWI-Prolog:*
bash
swipl


3. *Cargar el programa:*
prolog
?- [diagnostico].


4. *Ejecutar el diagnóstico:*
prolog
?- iniciar.


5. *Responder las preguntas:*
prolog
¿Tiene fiebre alta (mayor a 38.5°C)? si.
¿Tiene dolor de cabeza? si.
...


### Comandos Útiles

prolog
% Iniciar diagnóstico
?- iniciar.

% Ver ayuda
?- ayuda.

% Ver síntomas registrados
?- sintomas_registrados.


## 📊 Estructura del Proyecto


diagnostico-dengue-chikungunya/
│
├── diagnostico.pl          # Código principal del sistema experto
├── README.md               # Este archivo
├── docs/
│   ├── manual_usuario.pdf  # Manual de usuario
│   └── fuentes.md          # Referencias bibliográficas detalladas
└── video/
    └── demo.mp4            # Video demostración


## 🧪 Casos de Prueba

### Caso 1: Dengue Común
*Síntomas:* Fiebre alta, dolor de cabeza, dolor detrás de ojos, dolor muscular, náuseas  
*Diagnóstico Esperado:* Dengue  
*Tratamiento:* Reposo, hidratación, paracetamol

### Caso 2: Dengue Grave
*Síntomas:* Fiebre alta, dolor de cabeza, dolor detrás de ojos + sangrado de encías, dolor abdominal intenso  
*Diagnóstico Esperado:* Dengue Grave  
*Tratamiento:* Hospitalización inmediata

### Caso 3: Chikungunya
*Síntomas:* Fiebre alta, dolor articular intenso, hinchazón articulaciones, rigidez matutina  
*Diagnóstico Esperado:* Chikungunya  
*Tratamiento:* Manejo del dolor articular, fisioterapia

## ⚠ Disclaimer

Este sistema es una herramienta educativa y de apoyo al diagnóstico. *NO reemplaza* la evaluación médica profesional. Siempre debe:
- Consultar con un médico calificado
- Realizar pruebas de laboratorio confirmatorias
- Seguir las indicaciones de profesionales de la salud
- Acudir a emergencias si presenta signos de alarma

## 👥 Equipo de Desarrollo

- [Nombre Estudiante 1]
- [Nombre Estudiante 2]
- [Nombre Estudiante 3]
- [Nombre Estudiante 4]

*Curso:* Inteligencia Artificial / Sistemas Expertos  
*Profesor:* [Nombre del Profesor]  
*Fecha de Entrega:* Jueves 4 de Diciembre, 2025

## 📹 Video Demostración

[Enlace al video demostrativo en YouTube/Drive]

## 📝 Licencia

Este proyecto es de uso académico y educativo.

## 📧 Contacto

Para dudas o consultas sobre el proyecto:
- Email: [correo del equipo]
- Repositorio: https://github.com/[tu-usuario]/diagnostico-dengue-chikungunya

---

*Nota:* Este sistema experto fue desarrollado como parte del aprendizaje de Prolog y sistemas basados en conocimiento. La información médica se basa en fuentes oficiales de salud pública internacional.

---
URL de la Bibliografía:
https://www.gob.mx/salud/acciones-y-programas/todo-sobre-dengue-y-chikungunya#:~:text=Los%20dolores%20musculares%20y%20articulares,puede%20complicarse%20por%20la%20fiebre