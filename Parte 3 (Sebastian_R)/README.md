# MiniRust Lexer

Este proyecto consiste en el diseño y construcción de un Analizador Léxico (Lexer) para MiniRust, un subconjunto simplificado del lenguaje de programación Rust. El lexer ha sido desarrollado utilizando el metacompilador ANTLR4 y está diseñado para reconocer los componentes fundamentales de la sintaxis de Rust.

## 📝 Descripción del Lenguaje (MiniRust)
MiniRust es un lenguaje experimental que hereda la estructura de Rust pero limitada a funciones básicas, declaración de variables y tipos de datos primitivos. El lexer es capaz de identificar:

* Palabras Reservadas: `fn`, `let`, `mut`, `println!`, `return`.
* Tipos de Datos: `i32`, `f32`, `bool`, `str`.
* Identificadores: Nombres de variables y funciones (CamelCase o snake_case).
* Literales: Números enteros, flotantes, booleanos (`true`, `false`) y cadenas de texto.
* Operadores y Delimitadores: `+`, `-`, `*`, `/`, `=`, `->`, `{`, `}`, `(`, `)`, `;`, `:`.

## 🛠️ Requisitos Previos 
Para ejecutar este lexer en Windows, asegúrate de tener instalado:
* **Java Runtime Environment (JRE) / JDK**: (Versión 11 o superior).
* **Python 3.x**: (En caso de usar el runtime de Python).
* **ANTLR4**: El archivo .jar correspondiente (ej. antlr-4.13.1-complete.jar).

```//En caso de no tenerlo instalado, abra el terminal y coloque este comando:```
```bash
   pip install antlr4-python3-runtime
```

## 🚀 Instalación y Configuración  
1. **Configuración de Variables de Entorno**:

Asegúrate de que la ruta de Java y el archivo `.jar` de ANTLR estén correctamente configurados en el `PATH` de tu sistema.

2. **Generación del Lexer**:

Ejecuta el siguiente comando en la terminal para generar los archivos necesarios a partir de la gramática `.g4`:

```Bash
antlr4 MiniRust.g4
```

## 🧪 Pruebas
Para probar el lexer con un archivo de entrada (ej. `test.rs`), utiliza la herramienta `antlr4`:

```Bash
antlr4 -Dlanguage=Python3 MiniRust.g4
```
Ejemplo de código reconocido:
```Rust
fn main() {
    let mut x: i32 = 10;
    if x > 5 {
        x = x + 1;
    }
}
```
## **Resultado de la prueba**
<img width="452" height="761" alt="image" src="https://github.com/user-attachments/assets/d9541592-b982-4295-9b2e-58fb317f4fed" />


## 📁 Estructura del Repositorio

* `MiniRustLexer.g4`: Definición de la gramática léxica en formato ANTLR4.
* `test`: Archivos de código fuente de prueba.
* `docs`: Documentación detallada y manual de usuario de ANTLR4.
