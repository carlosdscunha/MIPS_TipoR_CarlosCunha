#include <stdint.h>
#include <stdio.h>

int main(void) {
    int32_t SrcA = 0x7FFFFFFF, SrcB = 0x00000001, ALUResult = 0x0000000;
    int ALUControl = 0b010, overflow = 0;

    switch (ALUControl) {
        case 0b010: ALUResult = (int32_t) ((uint32_t) SrcA + (uint32_t) SrcB); break;
        case 0b110: ALUResult = (int32_t) ((uint32_t) SrcA - (uint32_t) SrcB);
    }

    overflow =
    ((ALUControl == 0b010) && (((((SrcA >> 31) & 1) == 0 && ((SrcB >> 31) & 1) == 0) && (((ALUResult >> 31) & 1) != 0)) ||
                               ((((SrcA >> 31) & 1) != 0 && ((SrcB >> 31) & 1) != 0) && (((ALUResult >> 31) & 1) == 0)))) ||
    ((ALUControl == 0b110) && (((((SrcA >> 31) & 1) == 0 && ((SrcB >> 31) & 1) != 0) && (((ALUResult >> 31) & 1) != 0)) ||
                               ((((SrcA >> 31) & 1) != 0 && ((SrcB >> 31) & 1) == 0) && (((ALUResult >> 31) & 1) == 0))));

    printf("ALUResult <= 0x%0x\noverflow <= %d\n", ALUResult,overflow);
    return 0;
}
