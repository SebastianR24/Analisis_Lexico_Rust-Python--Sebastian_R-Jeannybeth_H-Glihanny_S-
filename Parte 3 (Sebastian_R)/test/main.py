import sys
from antlr4 import *
from MiniRust import MiniRust

def main(argv):
    if len(argv) < 2:
        print("Uso: python main.py <archivo_entrada>")
        return

    input_stream = FileStream(argv[1])
    lexer = MiniRust(input_stream)
    stream = CommonTokenStream(lexer)
    stream.fill()

    print(f"{'TYPE':<15} {'TEXT':<20}")
    print("-" * 35)

    for token in stream.tokens:
        # EOF es el token de fin de archivo
        if token.type == -1: 
            break
            
        # Obtenemos el nombre simbólico del token (ej. 'LET', 'ID')
        token_name = lexer.symbolicNames[token.type]
        print(f"{token_name:<15} {token.text:<20}")

if __name__ == '__main__':
    main(sys.argv)