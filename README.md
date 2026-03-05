# 🧮 Calculadora Móvil - Flutter

Una aplicación de calculadora para dispositivos móviles con diseño estilo iOS, desarrollada en Flutter.

## 📱 Características

- ✨ **Operaciones básicas**: Suma, resta, multiplicación y división
- 🎨 **Diseño moderno**: Interfaz estilo iOS con tema oscuro
- 🔢 **Soporte para decimales**: Usa coma (,) como separador decimal
- ➕➖ **Cambio de signo**: Función +/- para números positivos/negativos
- 📊 **Porcentajes**: Cálculo rápido de porcentajes
- 🔄 **Operaciones encadenadas**: Realiza múltiples cálculos consecutivos
- 📐 **Pantalla adaptativa**: El tamaño de fuente se ajusta según la longitud del número

## 🎯 Capturas de Pantalla

<div align="center">
  <img src="docs/calculator-preview.png" alt="Vista de la calculadora" width="300"/>
</div>

## 🚀 Comenzando

### Requisitos Previos

- Flutter SDK (versión 3.0 o superior)
- Dart SDK
- Un editor de código (VS Code, Android Studio, etc.)
- Para Android: Android Studio y SDK
- Para iOS: Xcode (solo en macOS)

### Instalación

1. Clona el repositorio:

```bash
git clone https://github.com/johan-850/calculadora-movil.git
cd calculadora-movil
```

2. Instala las dependencias:

```bash
flutter pub get
```

3. Verifica que tu entorno esté configurado correctamente:

```bash
flutter doctor
```

### Ejecutar la Aplicación

#### En Android:

```bash
flutter run -d android
```

#### En iOS:

```bash
flutter run -d ios
```

#### En Web:

```bash
flutter run -d chrome
```

#### En Windows:

```bash
flutter run -d windows
```

## 🏗️ Estructura del Proyecto

```
lib/
└── main.dart          # Archivo principal con toda la lógica de la aplicación
```

### Componentes Principales

- **CalculatorApp**: Widget raíz de la aplicación
- **CalculatorScreen**: Pantalla principal con la interfaz de usuario
- **_CalculatorScreenState**: Maneja el estado y la lógica de cálculo

## 🎨 Diseño

La aplicación replica el diseño de la calculadora de iOS con:

- **Fondo negro**: Para reducir fatiga visual
- **Botones grises oscuros** (#333333): Para dígitos (0-9) y punto decimal
- **Botones grises claros** (#A5A5A5): Para funciones (AC, +/-, %)
- **Botones naranjas** (Colors.orange): Para operadores (÷, ×, -, +, =)
- **Botón 0 de doble ancho**: Como en la calculadora de iOS
- **Bordes redondeados**: Radius de 36px para un look moderno

## 📖 Uso

### Operaciones Básicas

1. **Suma**: Ingresa el primer número → presiona `+` → ingresa el segundo número → presiona `=`
2. **Resta**: Ingresa el primer número → presiona `-` → ingresa el segundo número → presiona `=`
3. **Multiplicación**: Ingresa el primer número → presiona `×` → ingresa el segundo número → presiona `=`
4. **División**: Ingresa el primer número → presiona `÷` → ingresa el segundo número → presiona `=`

### Funciones Especiales

- **AC (All Clear)**: Reinicia la calculadora a 0
- **+/-**: Cambia el signo del número actual (positivo ↔ negativo)
- **%**: Convierte el número actual a porcentaje (divide entre 100)
- **,**: Añade un separador decimal al número

### Operaciones Encadenadas

Puedes realizar múltiples operaciones sin presionar `=`:
```
5 + 3 × 2 = 16
```

## 🛠️ Tecnologías Utilizadas

- **Flutter**: Framework de desarrollo multiplataforma
- **Dart**: Lenguaje de programación
- **Material Design**: Sistema de diseño para la UI

## 📝 Características Técnicas

- ✅ **Manejo de estado con StatefulWidget**
- ✅ **Validación de operaciones** (división por cero retorna 0)
- ✅ **Formato automático de resultados** (elimina decimales innecesarios)
- ✅ **Límite de precisión** (8 decimales máximo)
- ✅ **Interfaz responsive** (SafeArea para notches y bordes)
- ✅ **Hot reload habilitado** para desarrollo rápido

## 🤝 Contribuir

Las contribuciones son bienvenidas. Por favor:

1. Fork el proyecto
2. Crea una rama para tu característica (`git checkout -b feature/AmazingFeature`)
3. Commit tus cambios (`git commit -m 'Add some AmazingFeature'`)
4. Push a la rama (`git push origin feature/AmazingFeature`)
5. Abre un Pull Request

## 📋 Roadmap

- [ ] Agregar historial de operaciones
- [ ] Implementar funciones científicas (sin, cos, tan, etc.)
- [ ] Agregar temas personalizables
- [ ] Soporte para operaciones con memoria (M+, M-, MR, MC)
- [ ] Modo horizontal con calculadora científica
- [ ] Animaciones en las transiciones de botones

## 📄 Licencia

Este proyecto está bajo la Licencia MIT. Ver el archivo `LICENSE` para más detalles.

## 👨‍💻 Autor

**Johan** - [johan-850](https://github.com/johan-850)

## 🙏 Agradecimientos

- Diseño inspirado en la calculadora de iOS
- Comunidad de Flutter por el excelente framework
- [Documentación oficial de Flutter](https://flutter.dev/docs)

---

⭐ Si te gusta este proyecto, ¡dale una estrella en GitHub!
