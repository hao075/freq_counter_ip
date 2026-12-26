#include "platform.h"
#include "xil_printf.h"
#include "xparameters.h"
#include "xil_io.h"
#include "xil_types.h"
#include "sleep.h"

#define FREQ_IP_BASEADDR  XPAR_FREQ_COUNTER_IP_0_S_AXI_BASEADDR

int main(void) {
    init_platform();
    xil_printf("=== DO TAN SO TIN HIEU VAO (CUA SO 1S - MAX 50 MHZ) ===\r\n");

    while (1) {
        u32 freq_hz = Xil_In32(FREQ_IP_BASEADDR);

        if (freq_hz >= 1000000) {
            xil_printf("Tan so do duoc: %u Hz  -->  %u.%03u MHz\r\n",
                       (unsigned int)freq_hz,
                       (unsigned int)(freq_hz / 1000000),
                       (unsigned int)((freq_hz % 1000000) / 1000));
        } else if (freq_hz >= 1000) {
            xil_printf("Tan so do duoc: %u Hz  -->  %u.%03u kHz\r\n",
                       (unsigned int)freq_hz,
                       (unsigned int)(freq_hz / 1000),
                       (unsigned int)(freq_hz % 1000));
        } else {
            xil_printf("Tan so do duoc: %u Hz\r\n", (unsigned int)freq_hz);
        }

        sleep(1);
    }

    cleanup_platform();
    return 0;
}
