// ============================================================================
//  Notifications
//  Shows a console notification and writes it to the log.
//
//  In this file:
//    Console Notifications                        1
//    Built Again For Game 1.003.001               1
// ============================================================================

#include "functions.h"

// ============================================================================
//  Console Notifications
// ============================================================================

// Logs a message and shows it as a console notification starting with Leonida.
int64 notify_and_log(char *format, ...) {
    gcc_va_list arg;
    char s[3120];

    memset(s, 0, sizeof(s));
    strcpy(&s[45], "Leonida: ");
    va_start(arg, format);
    vsnprintf(&s[54], 0xBFAu, format, arg);
    log_line(&s[45]);
    return sceKernelSendNotificationRequest(0, s, 3120, 0);
}

// ============================================================================
//  Built Again For Game 1.003.001
// ============================================================================

// Logs a message and shows it as a console notification starting with Leonida.
int64 notify_and_log_7efb0(char *format, ...) {
    gcc_va_list arg;
    char s[3120];

    memset(s, 0, sizeof(s));
    strcpy(&s[45], "Leonida: ");
    va_start(arg, format);
    vsnprintf(&s[54], 0xBFAu, format, arg);
    log_line_7ede0(&s[45]);
    return sceKernelSendNotificationRequest(0, s, 3120, 0);
}
