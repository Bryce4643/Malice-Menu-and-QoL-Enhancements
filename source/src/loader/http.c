// ============================================================================
//  Http
//  Downloads over HTTP and HTTPS with redirects and certificate checks.
//
//  In this file:
//    Setting Up                                   2
//    Downloading                                  3
//    Certificates                                 2
//    Headers And Redirects                        2
//    Built Again For Game 1.003.001               8
// ============================================================================

#include "functions.h"

// ============================================================================
//  Setting Up
// ============================================================================

// Loads the network, SSL and HTTP modules and resolves their functions.
// LEOSTRIP: removed (HTTP/HTTPS client, name lookup, certificate checks).
int64 init_web_libraries(void) {
    return -1;
}

// Resolves a host name with the console's network resolver.
// LEOSTRIP: removed (HTTP/HTTPS client, name lookup, certificate checks).
int64 resolve_host_address(int64 arg_1, int64 arg_2) {
    return -1;
}

// ============================================================================
//  Downloading
// ============================================================================

// Downloads one URL with redirects, headers and certificate checks.
// LEOSTRIP: removed (HTTP/HTTPS client, name lookup, certificate checks).
int64 http_fetch_url(const char *text_1, int64 arg_1, uint32 arg_2, uint32 *pointer_1, uint32 *pointer_2, uint8 *pointer_3, uint64 arg_3,
                     char *text_2, uint32 *pointer_4, uint32 *pointer_5, void **pointer_6, int arg_4) {
    return -1;
}

extern Vec256 ymmword_401A638;

// Downloads one HTTPS address into a buffer and describes any failure.
// LEOSTRIP: removed (HTTP/HTTPS client, name lookup, certificate checks).
void *download_https_file(char *text_1, int arg_1, int *pointer_1, uint32 *pointer_2) {
    return (void *)-1;
}

extern _UNKNOWN loc_A032;
extern _UNKNOWN loc_A035;
extern _UNKNOWN loc_A029;

// Opens a GET request, checks the certificate and follows redirects up to a limit.
// LEOSTRIP: removed (HTTP/HTTPS client, name lookup, certificate checks).
int64 open_http_request(uint32 *pointer_1, char *text_1, char *text_2, uint32 *pointer_2, uint32 *pointer_3) {
    return -1;
}

// ============================================================================
//  Certificates
// ============================================================================

// Probably: callback that records certificate verification flags.
// LEOSTRIP: removed (HTTP/HTTPS client, name lookup, certificate checks).
int64 record_certificate_status(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5) {
    return -1;
}

extern Vec256 ymmword_40A6FA0;

// Verifies a server's certificate chain against built in roots and caches the result.
// LEOSTRIP: removed (HTTP/HTTPS client, name lookup, certificate checks).
int64 verify_server_certificate(char *s, char *text_1) {
    return -1;
}

// ============================================================================
//  Headers And Redirects
// ============================================================================

// Copies the value of a named line from a header block.
// LEOSTRIP: removed (HTTP/HTTPS client, name lookup, certificate checks).
int find_header_value(int64 arg_1, uint64 arg_2, const char *text, uint8 *pointer_1, uint64 arg_3) {
    return -1;
}

// Builds an absolute address from a redirect or relative link.
// LEOSTRIP: removed (HTTP/HTTPS client, name lookup, certificate checks).
int64 resolve_redirect_location(char *s1, const char *src, char *dest) {
    return -1;
}

// ============================================================================
//  Built Again For Game 1.003.001
// ============================================================================

// Loads the network, SSL and HTTP modules and resolves their functions.
// LEOSTRIP: removed (HTTP/HTTPS client, name lookup, certificate checks).
int64 init_web_libraries_b1990(void) {
    return -1;
}

// Downloads one URL with redirects, headers and certificate checks.
// LEOSTRIP: removed (HTTP/HTTPS client, name lookup, certificate checks).
int64 http_fetch_url_b23f0(const char *text_1, int64 arg_1, uint32 arg_2, uint32 *pointer_1, uint32 *pointer_2, uint8 *pointer_3,
                           uint64 arg_3, char *text_2, uint32 *pointer_4, uint32 *pointer_5, uint32 *pointer_6, int arg_4) {
    return -1;
}

// Probably: callback that records certificate verification flags.
// LEOSTRIP: removed (HTTP/HTTPS client, name lookup, certificate checks).
int64 record_certificate_status_b73a0(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5) {
    return -1;
}

extern Vec256 ymmword_4E7D4C0;

// Verifies a server's certificate chain against built in roots and caches the result.
// LEOSTRIP: removed (HTTP/HTTPS client, name lookup, certificate checks).
int64 verify_server_certificate_b7410(char *s, char *text_1) {
    return -1;
}

// Copies the value of a named line from a header block.
// LEOSTRIP: removed (HTTP/HTTPS client, name lookup, certificate checks).
int find_header_value_b8290(int64 arg_1, uint64 arg_2, const char *text, uint8 *pointer_1, uint64 arg_3) {
    return -1;
}

extern Vec256 ymmword_4DF0B58;

// Downloads an address over HTTP or HTTPS into a buffer and reports failures.
// LEOSTRIP: removed (HTTP/HTTPS client, name lookup, certificate checks).
void *download_url_body(char *text_1, int arg_1, int *pointer_1, uint32 *pointer_2) {
    return (void *)-1;
}

extern _UNKNOWN loc_A032;
extern _UNKNOWN loc_A035;
extern _UNKNOWN loc_A029;

// Opens a web request with certificate checks and follows redirects.
// LEOSTRIP: removed (HTTP/HTTPS client, name lookup, certificate checks).
int64 open_http_request_d8090(uint32 *pointer_1, char *text_1, char *text_2, uint32 *pointer_2, uint32 *pointer_3) {
    return -1;
}

// Turns a redirect location, absolute or relative, into a full address.
// LEOSTRIP: removed (HTTP/HTTPS client, name lookup, certificate checks).
int64 resolve_redirect_url(char *s1, const char *src, char *dest) {
    return -1;
}
