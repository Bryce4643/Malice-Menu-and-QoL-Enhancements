// ============================================================================
//  Online Crypto
//  Encryption of the online traffic (X25519, ChaCha20-Poly1305), SHA-1 and
//  the BearSSL library for TLS.
//
//  In this file:
//    Session Encryption                           14
//    TLS Client                                   13
//    TLS Engine                                   32
//    Record Ciphers                               32
//    Keys And Random                              23
//    Hash Functions                               36
//    RSA And Big Numbers                          18
//    Elliptic Curves                              43
//    AES DES ChaCha                               49
//    Built Again For Game 1.003.001               12
// ============================================================================

#include "functions.h"

// ============================================================================
//  Session Encryption
// ============================================================================

// Converts a hex string into bytes.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
void decode_hex_bytes(void *pointer_1, int64 text) {
}

// Compares a byte buffer with the value of a hex string.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 matches_hex_bytes(const void *pointer_1, char *text) {
    return 0;
}

// Computes an X25519 shared secret or public key.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 x25519_scalar_multiply(int64 *pointer_1, uint128 *pointer_2, int64 text) {
    return 0;
}

// Encrypts a packet body with a counter nonce and appends the authentication tag.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 seal_packet_with_counter(int64 arg_1, int64 arg_2, uint32 arg_3) {
    return 0;
}

// Checks and decrypts a received packet, returning its plain length.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 open_packet_with_counter(int arg_1, int64 arg_2, uint32 arg_3) {
    return 0;
}

// Produces one ChaCha20 key stream block from key, counter and nonce.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 chacha20_block(int64 arg_1, uint8 *pointer_1, int arg_2, uint8 *text) {
    return 0;
}

// Encrypts data and computes its authentication tag.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 chacha20_poly1305_encrypt(int64 arg_1, int64 arg_2, int64 arg_3, uint32 arg_4, int64 arg_5, uint32 arg_6) {
    return 0;
}

// Verifies the tag and then decrypts the data.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 chacha20_poly1305_decrypt(void *pointer_1, int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5) {
    return 0;
}

// Multiplies two Curve25519 field elements.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 fe25519_multiply(uint64 *pointer_1, uint64 *pointer_2, uint64 *pointer_3) {
    return 0;
}

// Encrypts or decrypts a buffer with the ChaCha20 key stream.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
void chacha20_xor(int64 arg_1, uint32 arg_2, int64 arg_3, int64 text) {
}

// Computes the Poly1305 tag over the header and ciphertext.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 poly1305_aead_tag(uint64 *pointer_1, int64 arg_1, int64 text, const void *pointer_2, uint32 arg_2, char *text_1, uint32 arg_3) {
    return 0;
}

// Adds one 16 byte block into the Poly1305 state.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
uint32 *poly1305_block(uint32 *pointer_1, int64 arg_1) {
    return (uint32 *)0;
}

extern _UNKNOWN __SET_PAIR__;

// Computes the SHA-1 of a buffer. Careful: this C does not know where the original gets kr30_4 from; the ELF
// uses the exact code.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 sha1_hash(void *pointer_1, int64 arg_1, int64 arg_2) {
    return 0;
}

// Processes one 64 byte SHA-1 block.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 sha1_transform(Vec128 *pointer_1, Vec128 *pointer_2) {
    return 0;
}

// ============================================================================
//  TLS Client
// ============================================================================

// Clears the TLS client context.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
void *br_ssl_client_zero(void *pointer_1) {
    return (void *)0;
}

// Starts a new TLS handshake for a server name.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_ssl_client_reset(void *pointer_1, int arg_1, int64 arg_2) {
    return 0;
}

// Sets up a TLS client with all algorithms and certificate checking.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_ssl_client_init_full(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    return 0;
}

// Sets the RSA signature verify function.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_ssl_engine_set_default_rsavrfy(int64 arg_1) {
    return 0;
}

// Returns the default RSA verify function.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
void *br_rsa_pkcs1_vrfy_get_default() {
    return (void *)0;
}

// Verifies an RSA PKCS#1 signature.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_rsa_i31_pkcs1_vrfy(const void *pointer_1, uint64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5) {
    return 0;
}

// Checks the signature padding and extracts the hash.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_rsa_pkcs1_sig_unpad(int64 arg_1, uint64 arg_2, uint8 *pointer_1, int64 arg_3, void *pointer_2) {
    return 0;
}

// Initialises the handshake state machine.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
uint32 *br_ssl_hs_client_init_main(int64 arg_1) {
    return (uint32 *)0;
}

// Runs the TLS client handshake state machine.
// clang-format off
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
void  br_ssl_hs_client_run(int64 arg_1, int64 p_dest, int64 arg_2, int64 arg_3, uint64 arg_4) {
}
// clang-format on

// Clears the multi hash context.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
void br_multihash_zero(uint128 *pointer_1) {
}

// Starts all configured hashes.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_multihash_init(uint64 *pointer_1) {
    return 0;
}

// Feeds data into all hashes.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
void br_multihash_update(void *pointer_1, uint64 arg_1, int64 arg_2) {
}

// Reads the digest of one hash.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_multihash_out(int64 arg_1, int arg_2, int64 arg_3) {
    return 0;
}

// ============================================================================
//  TLS Engine
// ============================================================================

// Records an engine error.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
void br_ssl_engine_fail(int64 arg_1, int arg_2) {
}

// Sets the input and output record buffers.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
void br_ssl_engine_set_buffers_bidi(int64 arg_1, int64 arg_2, uint64 arg_3, int arg_4) {
}

// Seeds the engine's random generator.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_ssl_engine_init_rand(int64 arg_1) {
    return 0;
}

// Adds entropy to the random generator.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_ssl_engine_inject_entropy(int64 arg_1, int64 arg_2, int64 arg_3) {
    return 0;
}

// Tells whether no incoming record is partly received.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_ssl_engine_recvrec_finished(int64 arg_1) {
    return 0;
}

// Limits a plaintext record to 16 KB.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 clear_max_plaintext(int64 arg_1, int64 *pointer_1, uint64 *pointer_2) {
    return 0;
}

// Writes the header of an unencrypted record.
// clang-format off
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64  clear_encrypt(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5) {
    return 0;
}
// clang-format on

// Sets the list of cipher suites.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
void *br_ssl_engine_set_suites(void *pointer_1, int64 arg_1, int64 arg_2) {
    return (void *)0;
}

// Passes pending handshake bytes into a record. Careful: this C does not know where the original gets rax from;
// the ELF uses the exact code.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
uint64 br_ssl_engine_flush_record(int64 arg_1) {
    return 0;
}

// Returns the buffer for outgoing application data.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_ssl_engine_sendapp_buf(void *pointer_1, int64 arg_1) {
    return 0;
}

// Accepts written application data.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
uint64 br_ssl_engine_sendapp_ack(int64 arg_1, int64 arg_2) {
    return 0;
}

// Returns received application data.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_ssl_engine_recvapp_buf(void *pointer_1, int64 arg_1) {
    return 0;
}

// Releases read application data.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_ssl_engine_recvapp_ack(int64 arg_1, int64 arg_2) {
    return 0;
}

// Releases read record payload.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_ssl_engine_recvpld_ack(int64 arg_1, int64 arg_2) {
    return 0;
}

// Returns record bytes waiting to be sent.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_ssl_engine_sendrec_buf(void *pointer_1, int64 arg_1) {
    return 0;
}

// Marks record bytes as sent.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_ssl_engine_sendrec_ack(int64 arg_1, int64 arg_2) {
    return 0;
}

// Runs the handshake processor on the available data. Careful: this C does not know where the original gets rax
// from; the ELF uses the exact code.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 jump_handshake(int64 arg_1, char arg_2) {
    return 0;
}

// Returns room for incoming record bytes.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_ssl_engine_recvrec_buf(void *pointer_1, int64 arg_1) {
    return 0;
}

// Processes received record bytes.
// clang-format off
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int16  br_ssl_engine_recvrec_ack(int64 arg_1, int64 arg_2) {
    return 0;
}
// clang-format on

// Returns which operations the engine can do.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_ssl_engine_current_state(int64 arg_1) {
    return 0;
}

// Closes the current outgoing record.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
void br_ssl_engine_flush(int64 arg_1, int arg_2) {
}

// Resets the engine for a handshake.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_ssl_engine_hs_reset(int64 arg_1, void (*pointer_1)(int64), int64 arg_2) {
    return 0;
}

// Returns the PRF for the negotiated version and hash.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_ssl_engine_get_PRF(int64 arg_1, int arg_2) {
    return 0;
}

// Derives the master secret.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_ssl_engine_compute_master(int64 arg_1, int arg_2, int64 arg_3, int64 arg_4) {
    return 0;
}

// Activates CBC decryption for incoming records.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_ssl_engine_switch_cbc_in(int64 arg_1, int arg_2, int arg_3, int arg_4, int64 arg_5, int64 arg_6) {
    return 0;
}

// Activates CBC encryption for outgoing records.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_ssl_engine_switch_cbc_out(int64 arg_1, int arg_2, int arg_3, int arg_4, int64 arg_5, int64 arg_6) {
    return 0;
}

// Activates GCM for incoming records.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_ssl_engine_switch_gcm_in(int64 arg_1, int arg_2, int arg_3, int64 arg_4, int64 arg_5) {
    return 0;
}

// Activates GCM for outgoing records.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_ssl_engine_switch_gcm_out(int64 arg_1, int arg_2, int arg_3, int64 arg_4, int64 arg_5) {
    return 0;
}

// Activates ChaCha20-Poly1305 for incoming records.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_ssl_engine_switch_chapol_in(int64 arg_1, int arg_2, int arg_3) {
    return 0;
}

// Activates ChaCha20-Poly1305 for outgoing records.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_ssl_engine_switch_chapol_out(int64 arg_1, int arg_2, int arg_3) {
    return 0;
}

// Activates CCM for incoming records.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_ssl_engine_switch_ccm_in(int64 arg_1, int arg_2, int arg_3, int64 arg_4, int64 arg_5, int64 arg_6) {
    return 0;
}

// Activates CCM for outgoing records.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_ssl_engine_switch_ccm_out(int64 arg_1, int arg_2, int arg_3, int64 arg_4, int64 arg_5, int64 arg_6) {
    return 0;
}

// ============================================================================
//  Record Ciphers
// ============================================================================

// Checks an incoming CBC record length.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 cbc_check_length(int64 arg_1, uint64 arg_2) {
    return 0;
}

// Decrypts and authenticates a CBC record. Careful: this C does not know where the original gets ymm1, ymm2,
// ymm3, ymm4 from; the ELF uses the exact code.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 cbc_decrypt(void *pointer_1, double amount_1, vec_f4 vector_1_in, int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    return 0;
}

// Sets up CBC decryption of records.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 in_cbc_init(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6, int64 arg_7, int64 arg_8, void *src) {
    return 0;
}

// Computes the room for plaintext in a CBC record.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 cbc_max_plaintext(int64 arg_1, uint64 *pointer_1, uint64 *pointer_2) {
    return 0;
}

// Authenticates and encrypts a CBC record.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 cbc_encrypt(int64 arg_1, int arg_2, uint32 arg_3, uint8 *pointer_1, uint64 *pointer_2) {
    return 0;
}

// Sets up CBC encryption of records.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 out_cbc_init(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6, int64 arg_7, int64 arg_8, void *src) {
    return 0;
}

// Constant time HMAC over data of secret length.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_hmac_outCT(uint128 *pointer_1, int64 arg_1, int64 arg_2, int64 arg_3, uint64 arg_4, void *pointer_2) {
    return 0;
}

// Checks an incoming CCM record length.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 ccm_check_length(int64 arg_1, uint64 arg_2) {
    return 0;
}

// Decrypts and verifies a CCM record.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 *ccm_decrypt(int64 arg_1, char arg_2, int16 arg_3, int64 *pointer_1, uint64 *pointer_2) {
    return (int64 *)0;
}

// Sets up CCM decryption of records.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 in_ccm_init(void *pointer_1, int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5) {
    return 0;
}

// Computes the room for plaintext in a CCM record.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 ccm_max_plaintext(int64 arg_1, int64 *pointer_1, int64 *pointer_2) {
    return 0;
}

// Encrypts and tags a CCM record.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 ccm_encrypt(void *pointer_1, int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    return 0;
}

// Sets up CCM encryption of records.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 out_ccm_init(void *pointer_1, int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5) {
    return 0;
}

// Binds a CCM context to a block cipher.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
void br_ccm_init(uint64 *pointer_1, int64 arg_1) {
}

// Starts a CCM computation with a nonce.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_ccm_reset(uint64 *pointer_1, void *pointer_2, uint64 arg_1, uint64 arg_2, uint64 arg_3, int64 arg_4) {
    return 0;
}

// Feeds additional authenticated data.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
void *br_ccm_aad_inject(uint64 *pointer_1, char *text_1, uint64 arg_1) {
    return (void *)0;
}

// Ends the additional data.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_ccm_flip(uint64 *pointer_1) {
    return 0;
}

// Encrypts or decrypts CCM data.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
uint64 br_ccm_run(uint64 *pointer_1, int arg_1, uint64 arg_2, uint64 arg_3) {
    return 0;
}

// Writes the CCM tag.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_ccm_get_tag(uint64 *pointer_1, void *pointer_2) {
    return 0;
}

// Compares the CCM tag in constant time.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_ccm_check_tag(uint64 *pointer_1, int64 arg_1) {
    return 0;
}

// Checks an incoming ChaCha20-Poly1305 record length.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 chapol_check_length(int64 arg_1, int64 arg_2) {
    return 0;
}

// Decrypts and verifies a ChaCha20-Poly1305 record.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 chapol_decrypt(void *pointer_1, int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    return 0;
}

// Sets up ChaCha20-Poly1305 decryption.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 in_chapol_init(void *pointer_1, int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    return 0;
}

// Computes the plaintext room in a record.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
uint64 chapol_max_plaintext(int64 arg_1, int64 *pointer_1, uint64 *pointer_2) {
    return 0;
}

// Encrypts and tags a ChaCha20-Poly1305 record.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 chapol_encrypt(void *pointer_1, int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    return 0;
}

// Sets up ChaCha20-Poly1305 encryption.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 out_chapol_init(void *pointer_1, int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    return 0;
}

// Checks an incoming GCM record length.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 gcm_check_length(int64 arg_1, int64 arg_2) {
    return 0;
}

// Decrypts and verifies a GCM record.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
uint64 *gcm_decrypt(int64 arg_1, char arg_2, int16 arg_3, uint64 *pointer_1, uint64 *pointer_2) {
    return (uint64 *)0;
}

// Sets up GCM decryption of records.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 in_gcm_init(void *pointer_1, int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5) {
    return 0;
}

// Computes the plaintext room in a GCM record.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 gcm_max_plaintext(int64 arg_1, int64 *pointer_1, int64 *pointer_2) {
    return 0;
}

// Encrypts and tags a GCM record.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 gcm_encrypt(void *pointer_1, int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    return 0;
}

// Sets up GCM encryption of records.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 out_gcm_init(void *pointer_1, int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5) {
    return 0;
}

// ============================================================================
//  Keys And Random
// ============================================================================

// TLS 1.0 key derivation function.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_tls10_prf(void *pointer_1, int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5) {
    return 0;
}

// Expands a secret with HMAC for the TLS PRF.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
void br_tls_phash(void *pointer_1, int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5) {
}

extern Vec256 ymmword_AEB480;
extern Vec256 ymmword_AEA4E0;

// Prepares an HMAC key.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_hmac_key_init(uint64 *pointer_1, int64 arg_1, uint8 *pointer_2, uint64 arg_2) {
    return 0;
}

// Starts an HMAC computation.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
uint64 br_hmac_init(void *pointer_1, uint64 arg_1, int64 arg_2) {
    return 0;
}

// Feeds data into an HMAC.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_hmac_update(int64 arg_1) {
    return 0;
}

// Writes the HMAC value.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_hmac_out(int64 *pointer_1, void *pointer_2) {
    return 0;
}

// TLS 1.2 PRF with SHA-256.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_tls12_sha256_prf(void *pointer_1, int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5) {
    return 0;
}

// TLS 1.2 PRF with SHA-384.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_tls12_sha384_prf(void *pointer_1, int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5) {
    return 0;
}

// Sets up the HMAC random generator.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_hmac_drbg_init(uint64 *pointer_1, int64 arg_1, int64 arg_2, int64 arg_3) {
    return 0;
}

// Mixes seed data into the generator.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_hmac_drbg_update(int64 arg_1, int64 arg_2, int64 arg_3) {
    return 0;
}

// Produces random bytes.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_hmac_drbg_generate(void *pointer_1, int64 arg_1, int64 arg_2) {
    return 0;
}

// Picks the system entropy source.
// clang-format off
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
void * br_prng_seeder_system(const char **pointer_1) {
    return (void *)0;
}
// clang-format on

extern _UNKNOWN _CF;

// Seeds from the RDRAND instruction.
// clang-format off
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64  seeder_rdrand(int64 arg_1) {
    return 0;
}
// clang-format on

// Seeds from /dev/urandom.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 seeder_urandom(int64 arg_1) {
    return 0;
}

// Selects the AES CBC implementations.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
void *br_ssl_engine_set_default_aes_cbc(uint64 *pointer_1) {
    return (void *)0;
}

// Selects the AES CCM implementations.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
void *br_ssl_engine_set_default_aes_ccm(uint64 *pointer_1) {
    return (void *)0;
}

// Selects the AES GCM implementations.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
void *br_ssl_engine_set_default_aes_gcm(uint64 *pointer_1) {
    return (void *)0;
}

// Returns the carry-less multiply GHASH if supported.
// clang-format off
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
void *br_ghash_pclmul_get() {
    return (void *)0;
}
// clang-format on

// GHASH using carry-less multiply.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_ghash_pclmul(Vec128 *pointer_1, Vec128 *pointer_2, Vec128 *pointer_3, uint64 arg_1) {
    return 0;
}

extern Vec256 ymmword_AEB8C0;
extern Vec256 ymmword_AE8E00;
extern Vec256 ymmword_AECC00;
extern Vec256 ymmword_AEB580;

// Portable constant time GHASH.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_ghash_ctmul64(Vec128 *pointer_1, Vec128 *pointer_2, Vec128 *pointer_3, uint64 arg_1) {
    return 0;
}

// Selects the ChaCha20-Poly1305 implementations.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
void *br_ssl_engine_set_default_chapol(uint64 *pointer_1) {
    return (void *)0;
}

// Selects the 3DES CBC implementations.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
void *br_ssl_engine_set_default_des_cbc(uint64 *pointer_1) {
    return (void *)0;
}

// Selects the elliptic curve and ECDSA verify code.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
void *br_ssl_engine_set_default_ecdsa(int64 arg_1) {
    return (void *)0;
}

// ============================================================================
//  Hash Functions
// ============================================================================

// SHA-256 compression of one block.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_sha2small_round(void *pointer_1, int64 arg_1) {
    return 0;
}

// Starts a SHA-224 hash.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
void *br_sha224_init(int64 arg_1) {
    return (void *)0;
}

// Feeds data into a SHA-224 or SHA-256 hash.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
void *br_sha224_update(void *pointer_1, uint64 arg_1, int64 arg_2) {
    return (void *)0;
}

// Writes the SHA-224 digest.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_sha224_out(int64 arg_1, int64 arg_2) {
    return 0;
}

// Pads and writes a SHA-2 digest of the given length.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 sha2small_out(int64 arg_1, int64 arg_2, uint32 arg_3) {
    return 0;
}

// Saves the hash state.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_sha224_state(int64 arg_1, int64 arg_2) {
    return 0;
}

// Restores the hash state.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_sha224_set_state(int64 arg_1, int64 arg_2, int64 arg_3) {
    return 0;
}

// Starts a SHA-256 hash.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
void *br_sha256_init(int64 arg_1) {
    return (void *)0;
}

// Writes the SHA-256 digest.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_sha256_out(int64 arg_1, int64 arg_2) {
    return 0;
}

// Reads big endian words.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_range_dec32be(uint64 arg_1, uint64 arg_2, uint64 arg_3) {
    return 0;
}

// Writes big endian words.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
void br_range_enc32be(uint64 arg_1, uint64 arg_2, uint64 arg_3) {
}

// MD5 compression of one block.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_md5_round(void *pointer_1, int64 arg_1) {
    return 0;
}

// Starts an MD5 hash.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
void *br_md5_init(int64 arg_1) {
    return (void *)0;
}

// Feeds data into MD5.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
void *br_md5_update(void *pointer_1, uint64 arg_1, int64 arg_2) {
    return (void *)0;
}

// Writes the MD5 digest.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_md5_out(int64 arg_1, int64 arg_2) {
    return 0;
}

// Saves the MD5 state.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_md5_state(int64 arg_1, int64 arg_2) {
    return 0;
}

// Restores the MD5 state.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_md5_set_state(int64 arg_1, int64 arg_2, int64 arg_3) {
    return 0;
}

// Reads little endian words.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_range_dec32le(int64 arg_1, uint64 arg_2, int64 arg_3) {
    return 0;
}

// Writes little endian words.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
void br_range_enc32le(int64 arg_1, int64 arg_2, uint64 arg_3) {
}

// SHA-1 compression of one block.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
Vec128 *br_sha1_round(void *pointer_1, int64 arg_1) {
    return (Vec128 *)0;
}

// Starts a SHA-1 hash.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
void *br_sha1_init(int64 arg_1) {
    return (void *)0;
}

// Feeds data into SHA-1.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
void *br_sha1_update(void *pointer_1, uint64 arg_1, int64 arg_2) {
    return (void *)0;
}

// Writes the SHA-1 digest.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_sha1_out(int64 arg_1, int64 arg_2) {
    return 0;
}

// Saves the SHA-1 state.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_sha1_state(int64 arg_1, int64 arg_2) {
    return 0;
}

// Restores the SHA-1 state.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_sha1_set_state(int64 arg_1, int64 arg_2, int64 arg_3) {
    return 0;
}

// Starts a SHA-384 hash.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
void *br_sha384_init(int64 arg_1) {
    return (void *)0;
}

// Feeds data into SHA-384 or SHA-512.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
void *br_sha384_update(void *pointer_1, uint64 arg_1, int64 arg_2) {
    return (void *)0;
}

// Writes the SHA-384 digest.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_sha384_out(int64 arg_1, int64 arg_2) {
    return 0;
}

// Pads and writes a long SHA-2 digest.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
void sha2big_out(int64 arg_1, int64 arg_2, uint32 arg_3) {
}

// Saves the SHA-384 state.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_sha384_state(int64 arg_1, int64 arg_2) {
    return 0;
}

// Restores the SHA-384 state.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_sha384_set_state(int64 arg_1, int64 arg_2, int64 arg_3) {
    return 0;
}

// Starts a SHA-512 hash.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
void *br_sha512_init(int64 arg_1) {
    return (void *)0;
}

// Writes the SHA-512 digest.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_sha512_out(int64 arg_1, int64 arg_2) {
    return 0;
}

// SHA-512 compression of one block.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_sha2big_round(void *pointer_1, int64 arg_1) {
    return 0;
}

// Writes big endian 64 bit words.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
void br_range_enc64be(int64 arg_1, int64 arg_2, int64 arg_3) {
}

// Reads big endian 64 bit words.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
void br_range_dec64be(int64 arg_1, int64 arg_2, int64 arg_3) {
}

// ============================================================================
//  RSA And Big Numbers
// ============================================================================

// Sets the RSA public operation of the client.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_ssl_client_set_default_rsapub(int64 arg_1) {
    return 0;
}

// Returns the default RSA public function.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
void *br_rsa_public_get_default() {
    return (void *)0;
}

// RSA public key operation.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_rsa_i31_public(int64 arg_1, int64 arg_2, int64 arg_3) {
    return 0;
}

// Reads a big number from bytes.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_i31_decode(uint32 *pointer_1, int64 arg_1, int64 arg_2) {
    return 0;
}

// Returns the encoded bit length of a big number.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_i31_bit_length(int64 arg_1, int64 arg_2) {
    return 0;
}

// Computes the Montgomery inverse constant.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_i31_ninv31(int arg_1) {
    return 0;
}

// Reads a number that must be below the modulus.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_i31_decode_mod(uint32 *pointer_1, int64 arg_1, uint64 arg_2, uint32 *pointer_2) {
    return 0;
}

// Windowed modular exponentiation.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_i31_modpow_opt(char *src, uint8 *pointer_1, int64 arg_1, int *pointer_2, uint32 arg_2, uint64 *pointer_3, uint64 arg_3) {
    return 0;
}

// Montgomery multiplication on 62 bit limbs.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
uint64 br_i62_montymul(uint64 *pointer_1, int64 arg_1, uint64 *pointer_2, uint64 *pointer_3, uint64 arg_2, int64 arg_3) {
    return 0;
}

// Shifts in a word and reduces modulo.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
void br_i31_muladd_small(void *pointer_1, int64 arg_1, int64 arg_2) {
}

// Constant time division of 64 by 32 bits.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_divrem(void *pointer_1, int64 arg_1, int64 arg_2, int64 arg_3) {
    return 0;
}

// Conditionally adds two big numbers.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_i31_add(uint32 *pointer_1, int64 arg_1, int arg_2) {
    return 0;
}

// Conditionally subtracts two big numbers.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_i31_sub(uint32 *pointer_1, int64 arg_1, int arg_2) {
    return 0;
}

// Modular exponentiation.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_i31_modpow(char *src, int64 arg_1, int64 arg_2, uint32 *pointer_1, uint32 br_i31_ninv31_2, void *pointer_2, void *srca) {
    return 0;
}

// Converts to Montgomery form.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_i31_to_monty(void *pointer_1, int64 arg_1) {
    return 0;
}

// Montgomery multiplication.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_i31_montymul(int *pointer_1, int64 arg_1, int64 arg_2, int *pointer_2, int br_i31_ninv31_2) {
    return 0;
}

// Constant time conditional copy.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
void br_ccopy(uint32 arg_1, uint64 arg_2, uint64 arg_3, uint64 arg_4) {
}

// Writes a big number as bytes.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
uint64 br_i31_encode(char *text_1, uint64 arg_1, uint32 *pointer_1) {
    return 0;
}

// ============================================================================
//  Elliptic Curves
// ============================================================================

// Returns a curve's generator point.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 ec_all_generator(int arg_1) {
    return 0;
}

// Returns a curve's order.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 ec_all_order(int arg_1) {
    return 0;
}

// Returns where the X coordinate lies in a point.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 ec_all_xoff(int arg_1) {
    return 0;
}

// Multiplies a point by a scalar on any curve.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 ec_all_mul(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int arg_5, double amount_1) {
    return 0;
}

// Multiplies the generator on any curve.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 ec_all_mulgen(Vec256 *pointer_1, int64 arg_1, int64 arg_2, int arg_3) {
    return 0;
}

// Computes a sum of two point products on any curve.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 ec_all_muladd(int64 arg_1, int64 arg_2, int arg_3, int arg_4, int arg_5, int arg_6) {
    return 0;
}

// Returns the P-256 generator.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
void *p256_generator(int64 arg_1, int64 arg_2) {
    return (void *)0;
}

// Returns the P-256 order.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
void *p256_order(int64 arg_1, int64 arg_2) {
    return (void *)0;
}

// Returns the X offset of a P-256 point.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 p256_xoff(int64 arg_1, int64 arg_2) {
    return 0;
}

// Multiplies a P-256 point by a scalar.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 p256_mul(int64 arg_1, int64 arg_2, int64 arg_3, uint64 arg_4) {
    return 0;
}

// Multiplies the P-256 generator.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 p256_mulgen(int64 arg_1, int64 arg_2, int64 arg_3) {
    return 0;
}

// Computes a sum of two P-256 products.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 p256_muladd(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6) {
    return 0;
}

// Reads and validates an encoded P-256 point.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 p256_point_decode(uint128 *pointer_1, char *text_1) {
    return 0;
}

// Scalar multiplication of a P-256 point. Careful: this C does not know where the original gets r8, r9 from; the
// ELF uses the exact code.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 p256_point_mul(uint128 *pointer_1, int64 arg_1, int64 arg_2) {
    return 0;
}

// Converts a point to affine form and writes it.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 p256_point_encode(int64 arg_1, int64 arg_2) {
    return 0;
}

// P-256 field Montgomery multiplication.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
uint64 p256_montymul(uint64 *pointer_1, uint64 *pointer_2, uint64 *pointer_3) {
    return 0;
}

// Doubles a P-256 point.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
uint64 p256_point_double(uint64 *pointer_1) {
    return 0;
}

// Adds two P-256 points.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 p256_point_add(uint64 *pointer_1, int64 arg_1) {
    return 0;
}

extern _UNKNOWN __SET_PAIR__;

// Table based multiplication of the generator. Careful: this C does not know where the original gets r15, xmm4_8
// from; the ELF uses the exact code.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
uint128 *p256_point_mulgen(uint128 *pointer_1, int64 arg_1, uint8 *pointer_2, int64 arg_2) {
    return (uint128 *)0;
}

// Inverts a P-256 field element.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
uint128 *p256_field_invert(uint128 *pointer_1, Vec256 *pointer_2) {
    return (uint128 *)0;
}

// Returns the Curve25519 base point.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
Vec256 *c25519_generator(int64 arg_1, int64 arg_2) {
    return (Vec256 *)0;
}

// Returns the Curve25519 order.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
void *c25519_order(int64 arg_1, int64 arg_2) {
    return (void *)0;
}

// Returns the X offset of a Curve25519 point.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 c25519_xoff(int64 arg_1, int64 arg_2) {
    return 0;
}

// Curve25519 scalar multiplication.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 c25519_mul(Vec256 *pointer_1, int64 arg_1, const void *pointer_2, uint64 arg_2) {
    return 0;
}

// Multiplies the Curve25519 base point.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 c25519_mulgen(Vec256 *pointer_1, int64 arg_1, int64 arg_2) {
    return 0;
}

// Always fails as Curve25519 has no point addition.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 c25519_muladd(void) {
    return 0;
}

// Multiplication modulo 2^255-19.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 f255_montymul(int64 arg_1, uint64 *pointer_1, uint64 *pointer_2) {
    return 0;
}

// Returns a prime curve's generator.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 ec_prime_generator(void *pointer_1, int64 arg_1) {
    return 0;
}

// Returns a prime curve's order.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 ec_prime_order(void *pointer_1, int64 arg_1) {
    return 0;
}

// Returns the X offset for a prime curve.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 ec_prime_xoff(void *pointer_1, int64 arg_1) {
    return 0;
}

// Scalar multiplication on a generic prime curve.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 ec_prime_mul(uint8 *pointer_1, void *pointer_2, int64 arg_1, int64 arg_2, int arg_3) {
    return 0;
}

// Multiplies the generator of a prime curve.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 ec_prime_mulgen(void *pointer_1, int64 arg_1, int64 arg_2, uint32 arg_3) {
    return 0;
}

// Computes a sum of two products on a prime curve.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 ec_prime_muladd(uint8 *pointer_1, int64 arg_1, void *pointer_2, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int arg_6) {
    return 0;
}

// Reads and validates a prime curve point.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 ec_point_decode(int64 arg_1, uint8 *pointer_1, int64 arg_2, int **pointer_2) {
    return 0;
}

// Multiplies a point on a prime curve. Careful: this C does not know where the original gets r8, r9 from; the
// ELF uses the exact code.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 ec_point_mul(int128 *pointer_1, uint8 *pointer_2, int64 arg_1, uint32 **pointer_3, int64 arg_2, int64 arg_3) {
    return 0;
}

// Runs the small program of curve field operations.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 run_code(int128 *pointer_1, int128 *pointer_2, int64 *pointer_3, uint16 *pointer_4) {
    return 0;
}

// Tells whether a big number is zero.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_i31_iszero(uint32 *pointer_1) {
    return 0;
}

// Verifies an ASN.1 encoded ECDSA signature.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_ecdsa_i31_vrfy_asn1(void *pointer_1, int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5) {
    return 0;
}

// Converts an ECDSA signature to raw form.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_ecdsa_asn1_to_raw(uint8 *pointer_1, uint64 arg_1) {
    return 0;
}

// Verifies a raw ECDSA signature.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_ecdsa_i31_vrfy_raw(uint32 *pointer_1, int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, uint64 arg_5) {
    return 0;
}

// Converts out of Montgomery form.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_i31_from_monty(void *pointer_1, int arg_1, int64 arg_2) {
    return 0;
}

// Turns a hash into a number of the order's length.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_ecdsa_i31_bits2int(uint32 *pointer_1, int64 arg_1, int64 arg_2, uint32 arg_3) {
    return 0;
}

// Shifts a big number right.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_i31_rshift(uint32 *pointer_1, char arg_1) {
    return 0;
}

// ============================================================================
//  AES DES ChaCha
// ============================================================================

// Sets up AES CBC decryption, 64 bit version.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_aes_ct64_cbcdec_init(int64 arg_1, int64 arg_2, int64 arg_3) {
    return 0;
}

// function_1699c0 could not be turned into C (882 bytes). The ELF has it from exact/loader/online_crypto.s.

// Bitsliced AES S-box on 64 bit words.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_aes_ct64_bitslice_Sbox(int64 *pointer_1) {
    return 0;
}

// Switches data between normal and bitsliced form. Careful: this C does not know where the original gets ymm5
// from; the ELF uses the exact code.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
uint64 br_aes_ct64_ortho(Vec128 *pointer_1) {
    return 0;
}

// Spreads a block into two bitslice words.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
uint64 br_aes_ct64_interleave_in(uint64 *pointer_1, uint64 *pointer_2, uint32 *pointer_3) {
    return 0;
}

// Collects a block from two bitslice words.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
void br_aes_ct64_interleave_out(Vec128 *pointer_1, uint64 arg_1, uint64 arg_2) {
}

// Expands an AES key, 64 bit version.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_aes_ct64_keysched(int64 arg_1, int64 arg_2, uint64 arg_3) {
    return 0;
}

// Expands the compact round keys.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_aes_ct64_skey_expand(uint64 arg_1, int arg_2, uint64 arg_3) {
    return 0;
}

// Sets up AES CBC encryption.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_aes_ct64_cbcenc_init(int64 arg_1, int64 arg_2, int64 arg_3) {
    return 0;
}

// Encrypts in CBC mode.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_aes_ct64_cbcenc_run(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, double amount_1, double amount_2) {
    return 0;
}

// Sets up AES CTR mode.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_aes_ct64_ctr_init(int64 arg_1, int64 arg_2, int64 arg_3) {
    return 0;
}

// Encrypts or decrypts in CTR mode.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_aes_ct64_ctr_run(int64 arg_1, int64 arg_2, uint32 arg_3, int64 arg_4, uint64 arg_5) {
    return 0;
}

// Sets up the combined CTR and CBC-MAC code.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_aes_ct64_ctrcbc_init(int64 arg_1, int64 arg_2, int64 arg_3) {
    return 0;
}

// CTR encryption for CCM.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
uint64 br_aes_ct64_ctrcbc_ctr(int64 arg_1, Vec128 *pointer_1, uint128 *pointer_2, uint64 arg_2) {
    return 0;
}

// CBC-MAC over blocks.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
uint128 *br_aes_ct64_ctrcbc_mac(void *pointer_1, int64 arg_1, int64 arg_2, int64 arg_3) {
    return (uint128 *)0;
}

// Encrypts in CTR mode and updates the CBC-MAC.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
void br_aes_ct64_ctrcbc_encrypt(int64 arg_1, Vec128 *pointer_1, Vec128 *pointer_2, uint128 *pointer_3, int64 arg_2) {
}

// Updates the CBC-MAC and decrypts in CTR mode.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_aes_ct64_ctrcbc_decrypt(int64 arg_1, Vec128 *pointer_1, Vec128 *pointer_2, int64 arg_2, int64 arg_3) {
    return 0;
}

// Bitsliced AES decryption rounds.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_aes_ct64_bitslice_decrypt(int arg_1, uint64 *pointer_1, Vec256 *pointer_2) {
    return 0;
}

// Bitsliced AES encryption rounds.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_aes_ct64_bitslice_encrypt(uint32 arg_1, uint64 *pointer_1, Vec256 *pointer_2) {
    return 0;
}

// Sets up AES CBC decryption, 32 bit version.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_aes_ct_cbcdec_init(int64 arg_1, int64 arg_2, int64 arg_3) {
    return 0;
}

// Decrypts in CBC mode.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_aes_ct_cbcdec_run(void *pointer_1, int64 arg_1, uint64 arg_2, int64 arg_3) {
    return 0;
}

// Bitsliced AES S-box on 32 bit words.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_aes_ct_bitslice_Sbox(uint32 *pointer_1) {
    return 0;
}

// Switches 32 bit data between normal and bitsliced form.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_aes_ct_ortho(uint64 *pointer_1) {
    return 0;
}

// Expands an AES key, 32 bit version.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_aes_ct_keysched(int64 arg_1, int64 arg_2, uint64 arg_3) {
    return 0;
}

// Expands the compact 32 bit round keys.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_aes_ct_skey_expand(uint64 arg_1, int arg_2, uint64 arg_3) {
    return 0;
}

extern Vec256 ymmword_AEAEA0;

// Bitsliced AES decryption rounds on 32 bit words.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_aes_ct_bitslice_decrypt(int arg_1, uint32 *pointer_1, int *pointer_2) {
    return 0;
}

// Returns the AES-NI CBC decryption class if supported. Careful: this C does not know where the original gets
// rdi from; the ELF uses the exact code.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
void *br_aes_x86ni_cbcdec_get_vtable(void) {
    return (void *)0;
}

// Sets up AES-NI CBC decryption.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_aes_x86ni_cbcdec_init(int64 arg_1, int64 arg_2, int64 arg_3) {
    return 0;
}

// Decrypts in CBC mode with AES-NI.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_aes_x86ni_cbcdec_run(void *pointer_1, int64 arg_1, uint64 arg_2, int64 arg_3) {
    return 0;
}

// Tells whether the processor has AES-NI.
// clang-format off
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_aes_x86ni_supported(int64 arg_1) {
    return 0;
}
// clang-format on

// Makes the AES-NI encryption round keys.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_aes_x86ni_keysched_enc(void *dest, int64 arg_1, int64 arg_2) {
    return 0;
}

// Expands an AES key with AES-NI.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 x86ni_keysched(uint128 *pointer_1, int64 arg_1, int64 arg_2) {
    return 0;
}

// Makes the AES-NI decryption round keys.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_aes_x86ni_keysched_dec(Vec128 *pointer_1, int64 arg_1, int64 arg_2) {
    return 0;
}

// Returns the AES-NI CBC encryption class if supported.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
void *br_aes_x86ni_cbcenc_get_vtable(int64 arg_1) {
    return (void *)0;
}

// Sets up AES-NI CBC encryption.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_aes_x86ni_cbcenc_init(int64 arg_1, int64 arg_2, int64 arg_3) {
    return 0;
}

// Encrypts in CBC mode with AES-NI.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_aes_x86ni_cbcenc_run(void *pointer_1, int64 arg_1, int64 arg_2, int64 arg_3) {
    return 0;
}

// Returns the AES-NI CTR class if supported.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
void *br_aes_x86ni_ctr_get_vtable(int64 arg_1) {
    return (void *)0;
}

// Sets up AES-NI CTR mode.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_aes_x86ni_ctr_init(int64 arg_1, int64 arg_2, int64 arg_3) {
    return 0;
}

// Runs CTR mode with AES-NI.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_aes_x86ni_ctr_run(void *pointer_1, uint32 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    return 0;
}

// Returns the AES-NI CTR with CBC-MAC class if supported.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
void *br_aes_x86ni_ctrcbc_get_vtable(int64 arg_1) {
    return (void *)0;
}

// Sets up the AES-NI combined code.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_aes_x86ni_ctrcbc_init(int64 arg_1, int64 arg_2, int64 arg_3) {
    return 0;
}

// CTR encryption with AES-NI.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
uint64 br_aes_x86ni_ctrcbc_ctr(int64 arg_1, Vec128 *pointer_1, uint128 *pointer_2, uint64 arg_2) {
    return 0;
}

// CBC-MAC with AES-NI.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_aes_x86ni_ctrcbc_mac(void *pointer_1, int64 arg_1, int64 arg_2, int64 arg_3) {
    return 0;
}

// Encrypts and updates the CBC-MAC with AES-NI.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_aes_x86ni_ctrcbc_encrypt(int64 arg_1, Vec128 *pointer_1, Vec128 *pointer_2, int128 *pointer_3, int64 arg_2) {
    return 0;
}

// Updates the CBC-MAC and decrypts with AES-NI.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_aes_x86ni_ctrcbc_decrypt(int64 arg_1, Vec128 *pointer_1, Vec128 *pointer_2, int64 arg_2, int64 arg_3) {
    return 0;
}

// Portable ChaCha20.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_chacha20_ct_run(int128 *pointer_1, int *pointer_2, uint32 arg_1, int64 arg_2, uint64 arg_3) {
    return 0;
}

// Returns the SSE2 ChaCha20 function.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
void *br_chacha20_sse2_get() {
    return (void *)0;
}

// ChaCha20 using SSE2.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 br_chacha20_sse2_run(Vec128 *pointer_1, uint64 *pointer_2, int32 arg_1, uint128 *pointer_3, uint64 arg_2) {
    return 0;
}

// Sets up DES CBC decryption.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
uint32 *br_des_ct_cbcdec_init(int64 arg_1, int64 arg_2, int64 arg_3) {
    return (uint32 *)0;
}

// ============================================================================
//  Built Again For Game 1.003.001
// ============================================================================

// Converts a hex string into bytes.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
void decode_hex_bytes_9cfc0(void *pointer_1, int64 text) {
}

// Compares a byte buffer with the value of a hex string.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 matches_hex_bytes_9d020(const void *pointer_1, char *text) {
    return 0;
}

// Computes an X25519 shared secret or public key.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 x25519_scalar_multiply_9d0b0(int64 *pointer_1, uint128 *pointer_2, int64 text) {
    return 0;
}

// Encrypts a packet body with a counter nonce and appends the authentication tag.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 seal_packet_with_counter_9ebd0(int64 arg_1, int64 arg_2, uint32 arg_3) {
    return 0;
}

// Checks and decrypts a received packet, returning its plain length.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 open_packet_with_counter_9ec50(int arg_1, int64 arg_2, uint32 arg_3) {
    return 0;
}

// Produces one ChaCha20 key stream block from key, counter and nonce.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 chacha20_block_9ecc0(int64 arg_1, uint8 *pointer_1, int arg_2, uint8 *text) {
    return 0;
}

// Encrypts data and computes its authentication tag.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 chacha20_poly1305_encrypt_a0680(int64 arg_1, int64 arg_2, int64 arg_3, uint32 arg_4, int64 arg_5, uint32 arg_6) {
    return 0;
}

// Verifies the tag and then decrypts the data.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 chacha20_poly1305_decrypt_a06e0(void *pointer_1, int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5) {
    return 0;
}

// Multiplies two Curve25519 field elements.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 fe25519_multiply_a0760(uint64 *pointer_1, uint64 *pointer_2, uint64 *pointer_3) {
    return 0;
}

// Encrypts or decrypts a buffer with the ChaCha20 key stream.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
void chacha20_xor_a0a80(int64 arg_1, uint32 arg_2, int64 arg_3, int64 text) {
}

// Computes the Poly1305 tag over the header and ciphertext.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
int64 poly1305_aead_tag_a0cf0(uint64 *pointer_1, int64 arg_1, int64 text, const void *pointer_2, uint32 arg_2, char *text_1, uint32 arg_3) {
    return 0;
}

// Adds one 16 byte block into the Poly1305 state.
// LEOSTRIP: removed (online packet encryption (X25519, ChaCha20-Poly1305) and the TLS library (BearSSL)).
uint32 *poly1305_block_a1230(uint32 *pointer_1, int64 arg_1) {
    return (uint32 *)0;
}
