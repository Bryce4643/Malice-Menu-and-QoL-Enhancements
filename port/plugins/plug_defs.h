/* Forced into every file of Malice Menu's code that goes into the module: where the old menu kept the screen's values in
 * its own control page (0x9200001000), which this menu uses for its own things, the module has memory of its own. */
#include "offsets.h"
#undef UI_CONTROL_BASE
#undef UI_GENERATION_ADDRESS
#undef UI_ROOT_ADDRESS
#undef UI_SCRATCH_ADDRESS
extern unsigned char g_uimem[0x1000];
#define UI_CONTROL_BASE ((uintptr_t)g_uimem)
#define UI_GENERATION_ADDRESS ((uintptr_t)g_uimem + 8)
#define UI_ROOT_ADDRESS ((uintptr_t)g_uimem + 0x38)
#define UI_SCRATCH_ADDRESS ((uintptr_t)g_uimem + 0xa8)
