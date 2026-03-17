# Validacion
# Si no se pasa FILE=nombre, el Makefile se detiene
ifndef FILE
$(error Error: Debes especificar el archivo. Ejemplo: make FILE=programa)
endif

BASE_NAME = $(basename $(FILE))
TARGET = bin/$(BASE_NAME)
OBJECT = obj/$(BASE_NAME).o
SOURCE = $(BASE_NAME).s

# Reglas

.PHONY: all clean setup

all: setup $(TARGET)

setup:
	@mkdir -p bin/ obj/

$(TARGET): $(OBJECT)
	@echo "Linkeando..."
	ld $(OBJECT) -o $(TARGET)

$(OBJECT): $(SOURCE)
	@echo "Compilando..."
	as -g $(SOURCE) -o $(OBJECT)

# limpieza
clean:
	rm -rf bin/ obj/

