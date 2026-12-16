#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <string.h>

int main() {
    char *comando;
    char mensaje[256];

    // 1. Elevación de privilegios
    // Forzamos UID real, efectivo y guardado a 0 (root)
    if (setresuid(0, 0, 0) == -1) {
        perror("setresuid");
        return 1;
    }

    // 2. Interfaz de usuario (basada en tus strings)
    printf("Message for root: ");
    
    // Usamos un formato de scanf que permite leer espacios hasta el salto de línea
    if (scanf("%255[^\n]", mensaje) != 1) {
        return 1;
    }

    // 3. Construcción del comando vulnerable
    // Replicamos exactamente la cadena: /bin/echo %s >> /root/messages.txt
    if (asprintf(&comando, "/bin/echo %s >> /root/messages.txt", mensaje) == -1) {
        return 1;
    }

    // 4. Ejecución
    // Al usar system(), el shell interpretará los caracteres como ';'
    system(comando);

    // Limpieza
    free(comando);

    return 0;
}
