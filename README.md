# Show the Turn (SwiftUI)

Mini aplicación en **SwiftUI** para iOS que sortea aleatoriamente entre **Addy** y **Sam**, actualizando el nombre, el color del texto y la ilustración al pulsar **Generate**[cite: 4, 5, 6].

## Capturas de pantalla

| Estado inicial | Resultado: Addy | Resultado: Sam |
| :---: | :---: | :---: |
| <img width="347" height="740" alt="Estado inicial" src="https://github.com/user-attachments/assets/b623b6e1-3205-4fac-8148-007f2ad282e0" /> | <img width="399" height="739" alt="Resultado Addy" src="https://github.com/user-attachments/assets/12dc1720-f110-4efb-a086-6ab8d8b0cdd9" /> | <img width="371" height="742" alt="Resultado Sam" src="https://github.com/user-attachments/assets/ff46a941-3e87-4bb6-978b-5309685676fb" /> |

## Características

* **Selección aleatoria sin repetición inmediata:** Filtra la opción actual antes de elegir la siguiente.
* **Cambio dinámico de UI:** Actualiza nombre, color (`colorText`) e ilustración (`ButterflyFeather`, `ButterflyAddy`, `FeatherSam`) con animación[cite: 4, 5, 6].
* **Interfaz con SwiftUI:** Layout con `ZStack`, `VStack`, tipografía serif y transiciones fluidas.

## Assets requeridos (`Assets.xcassets`)

* `ButterflyFeather` — Imagen inicial con mariposa y pluma[cite: 4].
* `ButterflyAddy` — Ilustración de mariposa azul para **Addy**[cite: 5].
* `FeatherSam` — Ilustración de pluma para **Sam**[cite: 6].

## Ejecución

1. Abre el proyecto en **Xcode**.
2. Coloca las capturas en una carpeta `screenshots/` (renombrándolas como `initial.png`, `addy.png` y `sam.png`, o ajusta las rutas en el `README.md`)[cite: 4, 5, 6].
3. Ejecuta en el simulador con `Cmd + R`.
