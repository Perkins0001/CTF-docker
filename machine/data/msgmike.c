#define _GNU_SOURCE    // <--- ESTO ES VITAL
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <string.h>

int main() {
    setresuid(1001, 1001, 1001);	
    system("cat /home/mike/msg.txt");

    return 0;
}
