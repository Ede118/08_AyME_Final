# Control de movimiento de un brazo robótico con motor PMSM

Proyecto Global Integrador de **Automática y Máquinas Eléctricas (311)**, Ingeniería Mecatrónica, Facultad de Ingeniería de la Universidad Nacional de Cuyo.

**Autores:** Federico Barrios R. y Lucía Muñiz.

**Docente:** Ing. Gabriel L. Julián.

El trabajo estudia el modelado, análisis y control de un brazo manipulador de un grado de libertad, accionado por un motor síncrono de imanes permanentes (**PMSM**) mediante un reductor planetario. El desarrollo recorre las ecuaciones físicas del accionamiento, el diseño de un control en cascada y su implementación discreta, utilizando MATLAB y Simulink.

## Documentación principal

- [Informe corregido en PDF](Informe/311%20-%20Informe%20Trabajo%20Integrador%20-%20Barrios,%20Muniz%20-%20Corregido.pdf).
- [Fuente LaTeX del informe](Informe/Informe_30_11_2026/main.tex), con figuras y bibliografía en la misma carpeta.
- [Fuentes empaquetadas de la versión final corregida](Informe/Informe_Version_Final_Corregida.zip).
- [Consignas del proyecto](Consignas%20y%20Datos/Consignas.pdf) y [guía de trabajo](Consignas%20y%20Datos/Guia%20del%20Proyecto%20Final.pdf).

## Sistema estudiado

El brazo gira alrededor de un eje horizontal y está sometido a gravedad, fricción viscosa y perturbaciones de torque. El reductor relaciona las coordenadas del motor y de la articulación con una relación de transmisión de **120:1**. La masa de carga se estudia dentro del intervalo de **0 a 1,5 kg**.

La planta integra la dinámica mecánica del conjunto motor–transmisión–carga, las ecuaciones electromagnéticas de la PMSM y la evolución térmica del estator. La resistencia del bobinado depende de la temperatura y las pérdidas Joule vinculan los subsistemas eléctrico y térmico. El accionamiento incluye además el inversor trifásico y los sensores de posición, corriente y temperatura.

La transformación de Park expresa las variables trifásicas en coordenadas **dq0** ligadas al rotor, con velocidad angular eléctrica `omega_r = P_p * omega_m`. Este marco facilita la representación de los acoplamientos y el diseño de los lazos de corriente.

## Recorrido del estudio

### Modelado y análisis a lazo abierto

- Deducción del modelo mecánico equivalente referido al eje motor, incluyendo las inercias reflejadas, la fricción y el torque gravitatorio.
- Formulación del modelo global no lineal con estados mecánicos, corrientes y temperatura.
- Linealización mediante jacobianos y representación local con parámetros variables (LPV).
- Obtención de modelos LTI reducido y aumentado mediante compensación por realimentación no lineal e hipótesis de simplificación.
- Cálculo de funciones de transferencia, polos y ceros, y análisis de estabilidad, controlabilidad y observabilidad.
- Comparación temporal entre el modelo no lineal desacoplado y el LTI: posición, velocidad, corrientes y temperatura.
- Estudio de los cuatro cuadrantes de operación, de condiciones iniciales no nulas de corriente directa y de consignas positivas y negativas en el eje directo.

El análisis de observabilidad distingue las variables que pueden reconstruirse según la medición disponible. En el modelo reducido, la posición permite observar los tres estados electromecánicos; desde la velocidad, con entradas conocidas, se observa el subsistema de velocidad y corriente de cuadratura, pero queda indeterminada la posición inicial.

### Control en cascada

La estructura de control transforma las referencias de movimiento en una consigna de torque y, posteriormente, en referencias de corriente y tensiones aplicadas al motor:

```text
Referencias de posición y velocidad
                ↓
       PID de movimiento
                ↓
Compensación de gravedad y fricción
                ↓
      Referencias de corriente
                ↓
   Reguladores de corriente dq0
                ↓
Compensación eléctrica y tensiones abc
                ↓
       Inversor → PMSM → Brazo
                ↑
    Sensores y estimador de estado
```

El modulador compensa los acoplamientos eléctricos y la fuerza contraelectromotriz, y contempla la compensación de la resistencia del estator. Los lazos internos regulan las corrientes; el lazo externo PID controla el movimiento mediante ganancias calculadas por asignación de polos. Se analiza también la migración de los polos al variar la masa de carga con ganancias fijas.

La velocidad angular se estima a partir de la posición medida mediante un observador del subsistema mecánico. El estudio compara la realimentación con y sin estimación e incorpora una variante del observador con acción integral para estudiar el error persistente ante perturbaciones de carga.

### Ensayos y componentes no ideales

Se evalúan el seguimiento de referencias de movimiento, el rechazo de escalones de torque de carga y la evolución de las variables eléctricas y térmicas. La comparación entre una consigna trapezoidal y una consigna suavizada permite estudiar cómo las transiciones de velocidad afectan la aceleración y el esfuerzo de control.

Se incorporan modelos de ancho de banda finito para los sensores y el inversor. Los ensayos permiten analizar la degradación del seguimiento y la estabilidad al introducir estas dinámicas, y estudiar modificaciones de sus escalas temporales.

### Implementación digital

El informe desarrolla el muestreo y la retención de señales mediante ZOH, la discretización de los integradores por el método trapezoidal de **Tustin** y la actualización de los estados internos del controlador. Se incluyen modelos discretos en Simulink y una formulación secuencial mediante **MATLAB Function**, manteniendo la planta física en tiempo continuo.

## Resultados y alcance

El informe presenta seguimiento de posición con la consigna suavizada para las masas ensayadas. El suavizado reduce las exigencias asociadas a los cambios bruscos de velocidad. Los ensayos con referencias más abruptas muestran demandas de tensión y picos de corriente que superan los límites del accionamiento.

El análisis térmico muestra que un buen seguimiento de movimiento puede coexistir con temperaturas superiores al límite admisible. Asimismo, el ancho de banda de los sensores y del inversor influye sobre el desempeño del lazo cerrado. Por ello, la evaluación considera conjuntamente seguimiento, rechazo de perturbaciones, esfuerzo eléctrico y temperatura.

Los resultados corresponden a modelos y simulaciones bajo las condiciones descritas en el informe. La validez de cada simplificación —resistencia constante, seguimiento ideal de corriente o desprecio del torque de reluctancia— se limita al modelo y al ensayo donde se aplica. El trabajo no incluye validación experimental sobre un accionamiento físico.

## Organización del repositorio

| Carpeta | Contenido |
|---|---|
| `MathWorks/` | Modelos de planta, controladores, observadores, sensores, inversores y bancos de ensayo; scripts de parámetros y generación de consignas y gráficos. |
| `Informe/` | Informe corregido, PDF con anotaciones y archivos de fuentes empaquetados. |
| `Informe/Informe_30_11_2026/` | Documento LaTeX editable, clase, bibliografía y figuras del informe. |
| `Consignas y Datos/` | Consignas, guía y plantilla de informe de la asignatura. |

### Archivos de MATLAB y Simulink

| Archivo en `MathWorks/` | Función |
|---|---|
| `coeficientes.m` y `BusTypes.m` | Parámetros físicos, condiciones iniciales, ganancias, análisis gráficos y definición de buses. |
| `Modelo_Global_NL.slx`, `Modelo_LTI.slx` y `Modelo_LTI_Aumentado.slx` | Modelos de la planta y sus aproximaciones. |
| `Modelo_LeyDeControlMinima.slx` y `Modelo_LeyDeControlMinima_Complementaria.slx` | Compensación de los acoplamientos por realimentación no lineal. |
| `Modulador_Torque_Equivalente.slx`, `Lazo_Torque.slx` y `Lazo_Corrientes.slx` | Conversión de la consigna de torque y regulación interna de corrientes. |
| `PID_Movimiento.slx` y `Selector_Consigna.slx` | Control externo y selección de referencias de movimiento. |
| `Estimador_Estado_Reducido.slx` y `observador_de_estado_reducido_retroalimentacion_integral.slx` | Estimación de los estados mecánicos. |
| `Modelo_Lazo_Cerrado.slx` y `Simulaciones_de_Control.slx` | Integración y ensayos del control continuo. |
| `Sensores_Reales.slx`, `Inversor_Real.slx` y sus variantes | Representación de sensores y actuadores no ideales. |
| `Modelo_Lazo_Cerrado_Discretizado.slx` y `Comparacion_Discreto*.slx` | Implementación y bancos de comparación del control discreto. |
| `suavizador_de_consigna.m` | Generación de la referencia de movimiento suavizada. |

## Uso de los archivos

Los modelos se desarrollaron con **MATLAB y Simulink**; el análisis de funciones de transferencia y mapas de polos utiliza herramientas de **Control System Toolbox**. Para trabajar con los ensayos, establecer `MathWorks/` como carpeta de trabajo e inicializar las variables con `coeficientes.m`. El script también contiene secciones de generación de gráficos.

Antes de ejecutar un banco, revisar sus condiciones iniciales, masa de carga, referencias, ganancias y configuración temporal. Los valores activos del script pueden corresponder a un ensayo particular y deben contrastarse con los de la figura o comparación que se quiera reproducir.

La función `cargar_p_control.m` referencia auxiliares de `Agents/Controlador_Digital`, carpeta local excluida del control de versiones. Para esa ruta de ejecución se necesitan dichos auxiliares; la formulación del algoritmo digital está documentada en el informe.

Para compilar el documento, utilizar `main.tex` junto con la clase, la bibliografía y los archivos de `attachments/` de `Informe/Informe_30_11_2026/`. El documento incluye instrucciones para la secuencia PDFLaTeX → BibTeX → PDFLaTeX → PDFLaTeX.

## Licencia

El repositorio incluye una [licencia MIT](LICENSE). Los materiales de cátedra y las referencias bibliográficas conservan la autoría y las condiciones de sus respectivas fuentes.
