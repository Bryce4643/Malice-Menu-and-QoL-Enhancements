// ============================================================================
//  Phone
//  Phone calls and messages that mods add.
//
//  In this file:
//    Phone                                        8
// ============================================================================

#include "functions.h"

// ============================================================================
//  Phone
// ============================================================================

// Lists the phone's message threads.
int64 phoneThreads(int64 arg_1, uint32 arg_2) {
    char is_on_script_thread_2;
    uint32 list_phone_message_threads_2;

    is_on_script_thread_2 = is_on_script_thread();
    if ((arg_2 & 0x80000000) != 0 || !is_on_script_thread_2 || !arg_1 && arg_2)
        return 0xFFFFFFFFLL;
    list_phone_message_threads_2 = list_phone_message_threads(arg_1, arg_2);
    log_phone_error_once((int)aPhonethreads);
    return list_phone_message_threads_2;
}

// Logs each distinct phone error once.
uint8 *log_phone_error_once(int arg_1) {
    int64 i;
    uint8 *result;
    uint8 *pointer_1;

    result = get_story_error_text();
    if (*result) {
        for (i = 0; i != 128; i += 8) {
            pointer_1 = *(uint8 **)((char *)&phone_data_383b10 + i);
            if (pointer_1 == result)
                break;
            if (!pointer_1) {
                *(uint64 *)((char *)&phone_data_383b10 + i) = result;
                return (uint8 *)write_log_line_cc1cc("%s: %s", arg_1, result);
            }
        }
    }
    return result;
}

// Lists the messages of a thread.
int64 phoneMessages(int64 arg_1, int64 arg_2, uint32 arg_3) {
    char is_on_script_thread_2;
    uint32 mark_message_thread_read_2;

    is_on_script_thread_2 = is_on_script_thread();
    if ((arg_3 & 0x80000000) != 0 || !is_on_script_thread_2 || !arg_2 && arg_3)
        return 0xFFFFFFFFLL;
    mark_message_thread_read_2 = mark_message_thread_read(arg_1, (uint8 *)arg_2, arg_3);
    log_phone_error_once((int)aPhonemessages);
    return mark_message_thread_read_2;
}

// Returns the state of a message.
int64 phoneMessageState(int64 arg_1) {
    uint32 message_read_state;

    if (!(uint8)is_on_script_thread())
        return 0xFFFFFFFFLL;
    message_read_state = get_message_read_state(arg_1);
    log_phone_error_once((int)aPhonemessagest);
    return message_read_state;
}

// Lists the phone contacts.
int64 phoneContacts(int64 arg_1, uint32 arg_2) {
    char is_on_script_thread_2;
    uint32 list_phone_contacts_2;

    is_on_script_thread_2 = is_on_script_thread();
    if ((arg_2 & 0x80000000) != 0 || !is_on_script_thread_2 || !arg_1 && arg_2)
        return 0xFFFFFFFFLL;
    list_phone_contacts_2 = list_phone_contacts(arg_1, arg_2);
    log_phone_error_once((int)aPhonecontacts);
    return list_phone_contacts_2;
}

// Lists the phone's SIM cards.
int64 phoneSims(int64 arg_1, uint32 arg_2) {
    char is_on_script_thread_2;
    uint32 list_phone_sims_2;

    is_on_script_thread_2 = is_on_script_thread();
    if ((arg_2 & 0x80000000) != 0 || !is_on_script_thread_2 || !arg_1 && arg_2)
        return 0xFFFFFFFFLL;
    list_phone_sims_2 = list_phone_sims(arg_1, arg_2);
    log_phone_error_once((int)aPhonesims);
    return list_phone_sims_2;
}

// Lists the threads of one SIM.
int64 phoneSimThreads(int64 arg_1, int64 arg_2, uint32 arg_3) {
    char is_on_script_thread_2;
    uint32 list_sim_message_threads_2;

    is_on_script_thread_2 = is_on_script_thread();
    if ((arg_3 & 0x80000000) != 0 || !is_on_script_thread_2 || !arg_2 && arg_3)
        return 0xFFFFFFFFLL;
    list_sim_message_threads_2 = list_sim_message_threads(arg_1, (uint64 *)arg_2, arg_3);
    log_phone_error_once((int)aPhonesimthread);
    return list_sim_message_threads_2;
}

// Calls a contact.
int64 phoneCall(int64 arg_1) {
    uint32 phone_call_manager;

    if (!(uint8)is_on_script_thread())
        return 0xFFFFFFFFLL;
    phone_call_manager = read_phone_call_manager(arg_1);
    log_phone_error_once((int)aPhonecall);
    return phone_call_manager;
}
