#include <stdint.h>
#include <stdio.h>

int main(void) {
    int32_t SrcA = 0x00000000;
    int32_t SrcB = 0x00000001;
    int32_t ALUResult = 0x0000000;
    int ALUControl = 0b110;
    int overflow;

    if (ALUControl == 0b010) {
        ALUResult = (int32_t) ((uint32_t) SrcA + (uint32_t) SrcB);
        // if (((SrcA >> 31) & 1) == 0 && ((SrcB >> 31) & 1) == 0)
        //     overflow = (((ALUResult >> 31) & 1) != 0) ? 1 : 0;
        // else if (((SrcA >> 31) & 1) != 0 && ((SrcB >> 31) & 1) != 0)
        //     overflow = (((ALUResult >> 31) & 1) == 0) ? 1 : 0;
        // else
        //     overflow = 0;

    } else if ((ALUControl == 0b110)) {
        ALUResult = (int32_t) ((uint32_t) SrcA - (uint32_t) SrcB);
        // if (((SrcA >> 31) & 1) == 0 && ((SrcB >> 31) & 1) != 0)
        //     overflow = (((ALUResult >> 31) & 1) != 0) ? 1 : 0;
        // else if (((SrcA >> 31) & 1) != 0 && ((SrcB >> 31) & 1) == 0)
        //     overflow = (((ALUResult >> 31) & 1) == 0) ? 1 : 0;
        // else
        //     overflow = 0;
    } // else
      // overflow = 0;

    overflow = ((ALUControl == 0b010) &&
                (((((SrcA >> 31) & 1) == 0 && ((SrcB >> 31) & 1) == 0) && (((ALUResult >> 31) & 1) != 0)) ||
                 ((((SrcA >> 31) & 1) != 0 && ((SrcB >> 31) & 1) != 0) && (((ALUResult >> 31) & 1) == 0)))) ||
               ((ALUControl == 0b110) &&
                (((((SrcA >> 31) & 1) == 0 && ((SrcB >> 31) & 1) != 0) && (((ALUResult >> 31) & 1) != 0)) ||
                 ((((SrcA >> 31) & 1) != 0 && ((SrcB >> 31) & 1) == 0) && (((ALUResult >> 31) & 1) == 0))))
               ? 1
               : 0;

    printf("ALUResult <= 0x%0x\n", ALUResult);
    printf("ALUResult <= 0b%b\n", ALUResult);

    printf("overflow <= %d\n", overflow);
    return 0;
}
