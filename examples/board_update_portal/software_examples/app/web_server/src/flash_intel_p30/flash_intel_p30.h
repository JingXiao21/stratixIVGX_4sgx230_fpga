#ifndef __FLASH_INTEL_P30_H_DEFINED__
#define __FLASH_INTEL_P30_H_DEFINED__

#include <alt_types.h>

#define MAX_FLASH_BLOCKS ( 511 + 4 )

// Arbitrary "timeout" values.
#define FLASH_INTEL_P30_BUFFER_READY_POLLING_LIMIT 1000000
#define FLASH_INTEL_P30_PROGRAM_DONE_POLLING_LIMIT 1000000
#define FLASH_INTEL_P30_ERASE_DONE_POLLING_LIMIT   100000000



int flash_intel_p30_write (alt_u32 base,
			   alt_u32 offset,
			   alt_u16* buffer,
			   int word_count  );

int flash_intel_p30_erase (alt_u32 base,
			   alt_u32 offset,
			   alt_u32 byte_count);


#endif //__FLASH_INTEL_P30_H_DEFINED__
