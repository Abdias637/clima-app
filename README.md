# 🌦️ Clima Seguro

**Autor:** Abdías Meraz Alvarado  
**Proyecto Flutter — Aplicación de Clima en Tiempo Real**

---

## 🧩 Descripción del Proyecto

**Clima Seguro** es una aplicación móvil desarrollada con **Flutter** que permite consultar el estado del clima en tiempo real de cualquier ciudad ingresada por el usuario.  
El sistema se conecta a la API gratuita de **OpenWeatherMap**, obteniendo datos como temperatura, humedad, velocidad del viento y descripción del clima en español.  

El proyecto se enfoca en **consumir una API REST de forma segura**, integrando el manejo de claves mediante un archivo `.env` y el paquete `flutter_dotenv`, cumpliendo con las buenas prácticas de seguridad recomendadas por **OWASP**.

---

## ⚙️ Funcionalidades Principales

- 🌍 Consultar el clima actual ingresando el nombre de una ciudad.  
- 🌡️ Mostrar temperatura, sensación térmica, humedad y velocidad del viento.  
- 💬 Descripción del clima (ej. “nublado”, “soleado”) en idioma español.  
- 🔄 Manejo de estados: cargando, error, y sin resultados.  
- 🔐 Lectura segura de la clave API desde archivo `.env`.  
- ⚠️ Manejo de errores y validación de entrada (ciudad vacía, error 404, etc.).  
- 🕒 Control de tiempo de espera en peticiones (timeout de 8 segundos).  
- 💾 Estructura de código limpia con patrón Provider (MVVM simple).

---

## 🧠 Tecnologías Utilizadas

| Tecnología | Descripción |
|-------------|-------------|
| **Flutter** | Framework de desarrollo multiplataforma. |
| **Dart** | Lenguaje de programación del entorno Flutter. |
| **HTTP** | Para realizar peticiones REST a la API de clima. |
| **flutter_dotenv** | Para la carga de variables de entorno y manejo de secretos. |
| **Provider** | Para la gestión del estado de los datos meteorológicos. |
| **Material Design** | Interfaz visual moderna y adaptable. |
| **OpenWeatherMap API** | Servicio REST que provee información meteorológica. |

---
