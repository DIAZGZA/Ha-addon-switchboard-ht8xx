
# Switchboard Grandstream HT8xx

Complemento para Home Assistant OS que supervisa los registros Syslog de adaptadores telefónicos Grandstream ATA y envía un aviso mediante webhook cuando entra una llamada.

*(Basado en el proyecto original de noahhusby, adaptado para permitir configurar el puerto UDP desde la interfaz gráfica de Home Assistant).*

## Dispositivos compatibles
* Serie Grandstream HT8xx (HT801, HT802, HT812, HT813, HT814, HT818, HT841 y HT881).

## Instalación en Home Assistant OS

[![Abrir tu instancia de Home Assistant y mostrar el diálogo para agregar un repositorio de add-ons con una URL específica ya rellenada.](https://my.home-assistant.io/badges/supervisor_add_addon_repository.svg)](https://my.home-assistant.io/redirect/supervisor_add_addon_repository/?repository_url=https%3A%2F%2Fgithub.com%2FDIAZGZA%2FHa-addon-switchboard-ht8xx)


1. Abre Home Assistant y ve a **Ajustes > Complementos > Tienda de complementos**.
2. Pulsa el menú superior derecho (**⋮**) y selecciona **Repositorios**.
3. Añade esta URL:
   `https://github.com`
4. Pulsa **Añadir**, busca **Switchboard Grandstream HT8xx** en la tienda e instálalo.

## Configuración del complemento
1. Entra en la pestaña **Configuración** del complemento instalado.
2. Define el **puerto UDP** que deseas utilizar (por defecto `1514`, para evitar conflictos con el puerto `514` del sistema) y el nombre del webhook (`incoming_call`).
3. Guarda los cambios e inicia el complemento.

## Configuración del adaptador Grandstream ATA
1. Accede al panel web de tu adaptador Grandstream mediante su dirección IP.
2. Ve al apartado **Advanced Settings** (o configuración de mantenimiento/Syslog).
3. En el campo **Syslog Server**, escribe la IP de tu servidor Home Assistant seguida de dos puntos y el puerto elegido (ejemplo: `192.168.1.50:1514`).
4. Guarda y aplica los ajustes en el adaptador.

## Ejemplo de automatización
Puedes crear una automatización en Home Assistant que reaccione al webhook `incoming_call` y muestre una notificación en tu móvil o televisor con las variables `{{ trigger.json.caller_name }}` y `{{ trigger.json.phone_number }}`.
