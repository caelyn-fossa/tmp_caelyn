/* Small demo program that uses the vendored zlib in third_party/zlib. */

#include <stdio.h>
#include <string.h>

#include "zlib.h"

int main(void)
{
    const char *message = "tmp_caelyn: hello from vendored zlib, hello from vendored zlib";
    uLong message_len = (uLong)strlen(message) + 1;

    Bytef compressed[256];
    uLongf compressed_len = sizeof(compressed);
    char restored[256];
    uLongf restored_len = sizeof(restored);

    if (compress(compressed, &compressed_len, (const Bytef *)message, message_len) != Z_OK) {
        fprintf(stderr, "compress failed\n");
        return 1;
    }
    if (uncompress((Bytef *)restored, &restored_len, compressed, compressed_len) != Z_OK) {
        fprintf(stderr, "uncompress failed\n");
        return 1;
    }

    printf("zlib version: %s\n", zlibVersion());
    printf("compressed %lu bytes to %lu bytes\n", message_len, (unsigned long)compressed_len);
    printf("adler32: %08lx\n", adler32(1L, (const Bytef *)message, (uInt)message_len));
    printf("round trip: %s\n", strcmp(message, restored) == 0 ? "ok" : "MISMATCH");
    return strcmp(message, restored) == 0 ? 0 : 1;
}
