# MiniRust Lexer

Este proyecto implementa un analizador léxico (Lexer) para el lenguaje **MiniRust**, un subconjunto simplificado de Rust, utilizando el metacompilador **ANTLR4**.

## Descripción del Lenguaje
El lenguaje soporta:
- Declaración de variables (`let`, `mut`).
- Tipos de datos básicos (`i32`, `bool`).
- Control de flujo (`if`, `else`, `while`).
- Funciones (`fn`, `return`).
- Operaciones aritméticas y lógicas básicas.

## Requisitos Previos
1. **Java JRE/JDK** (versión 11 o superior).
2. **Python 3** (para ejecutar el runtime del lexer).
3. **Librería ANTLR4 Runtime para Python**:
   ```bash
   pip install antlr4-python3-runtime

   