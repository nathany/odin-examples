// On Windows:
// clang -Wall -Wextra --analyze overflow.c
// clang -Wall -Wextra -fsanitize=address -g -O0 overflow.c -o overflow.exe

// cl /W4 /analyze /c overflow.c
// cl /W4 /fsanitize=address /Zi /Od overflow.c /Fe:overflow.exe
#include <stdlib.h>

int main(void) {
  unsigned char *buf = malloc(128);
  buf[128] = 42;
  free(buf);
  return 0;
}
