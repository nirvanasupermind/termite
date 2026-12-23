#include <iostream>
#include <string>
#include <utility>
#include <cstdint>
#include "../core/tryte.h"
#include "../core/word.h"
#include "../core/terfloat.h"

namespace termite {
    class Mem {
    public:
        static constexpr uint32_t MAX_MEM = 43046721;
        std::vector<Tryte> data;

        void initialize();
        // Read 1 tryte with uint32_t address
        Tryte get_tryte(uint32_t addr) const;
        // Read 1 tryte with ternry word address
        Tryte get_tryte(const Word& addr) const;
        Word get_word(const Word& addr) const;
        void set_tryte(const Word& addr, const Tryte& val);
        void set_word(const Word& addr, const Word& val);
    };

    class CPU {
    public:
        Word regs[9];
        Word flags;
        std::stack<TerFloat> st;
        // register indices
        static constexpr int32_t REG_AX = 0;
        static constexpr int32_t REG_BX = 1;
        static constexpr int32_t REG_CX = 2;
        static constexpr int32_t REG_SP = 3;
        static constexpr int32_t REG_BP = 4;
        static constexpr int32_t REG_DI = 5;
        static constexpr int32_t REG_SI = 6;
        static constexpr int32_t REG_DX = 7;
        static constexpr int32_t REG_IP = 8;
        // opcodes
        static constexpr int32_t INS_MOV = -40; // DD
        static constexpr int32_t INS_LDT = -39; // DC
        static constexpr int32_t INS_STT = -38; // DB
        static constexpr int32_t INS_XCHG = -37; // DA
        static constexpr int32_t INS_PUSH = -36; // D0
        static constexpr int32_t INS_POP = -35; // D1
        static constexpr int32_t INS_PUSHF = -34; // D2
        static constexpr int32_t INS_POPF = -33; // D3        
        static constexpr int32_t INS_AND = -32; // D4
        static constexpr int32_t INS_OR = -31; // CD
        static constexpr int32_t INS_XOR = -30; // CC
        static constexpr int32_t INS_SHL = -29; // CB
        static constexpr int32_t INS_SHR = -28; // CA
        static constexpr int32_t INS_ADD = -27; // C0
        static constexpr int32_t INS_ADC = -26; // C1
        static constexpr int32_t INS_SUB = -25; // C2
        static constexpr int32_t INS_SBB = -24; // C3
        static constexpr int32_t INS_MUL = -23; // C4
        static constexpr int32_t INS_DIV = -22; // BD
        static constexpr int32_t INS_NEG = -21; // BC
        static constexpr int32_t INS_CMP = -20; // BB
        static constexpr int32_t INS_CST = -19; // BA
        static constexpr int32_t INS_CALL = -18; // B0
        static constexpr int32_t INS_RET = -17; // B1
        static constexpr int32_t INS_JMP = -16; // B2
        static constexpr int32_t INS_JL = -15; // B3
        static constexpr int32_t INS_JLE = -14; // B4
        static constexpr int32_t INS_JG = -13; // AD
        static constexpr int32_t INS_JGE = -12; // AC
        static constexpr int32_t INS_JE = -11; // AB
        static constexpr int32_t INS_JNE = -10; // AA
        static constexpr int32_t INS_JC = -9; // A0
        static constexpr int32_t INS_JNC = -8; // A1
        static constexpr int32_t INS_INT = -7; // A2
        static constexpr int32_t INS_FLD = 17; // 2A        
        static constexpr int32_t INS_FST = 18; // 20
        static constexpr int32_t INS_FSTP = 19; // 21
        static constexpr int32_t INS_FADD = 20; // 22
        static constexpr int32_t INS_FSUB = 21; // 23
        static constexpr int32_t INS_FMUL = 22; // 24
        static constexpr int32_t INS_FDIV = 23; // 3D
        static constexpr int32_t INS_FMOD = 24; // 3C
        static constexpr int32_t INS_FSQRT = 25; // 3B
        static constexpr int32_t INS_FSIN = 26; // 3A
        static constexpr int32_t INS_FCOS = 27; // 30
        static constexpr int32_t INS_FTAN = 28; // 31
        static constexpr int32_t INS_FATAN = 29; // 32
        static constexpr int32_t INS_FEXP = 30; // 33
        static constexpr int32_t INS_FLOG = 31; // 34
        static constexpr int32_t INS_FABS = 32; // 4D
        static constexpr int32_t INS_FFLOOR = 33; // 4C
        static constexpr int32_t INS_FCMP = 34; // 4B
        static constexpr int32_t INS_FCST = 35; // 4A
        static constexpr int32_t INS_FILD = 36; // 40
        static constexpr int32_t INS_FIST = 37; // 41     
        static constexpr int32_t INS_FISTP = 38; // 42    
        static constexpr int32_t INS_FNEG = 39; // 43    

        void reset(Mem& memory);
        void set_sign_flag(Word& cycles, Mem& memory, const Word& result);
        void set_sign_flag_float(Word& cycles, Mem& memory, const TerFloat& result);

        Tryte fetch_tryte(Word& cycles, Mem& memory);
        Word fetch_word(Word& cycles, Mem& memory);
        Word get_addr_mode(Word& cycles, Mem& memory, const Word& mode, const Word& reg, const Word& imm);
        void print_state();
        void execute(Word& cycles, Mem& memory, bool verbose = false);
        void exec_text(std::string& text, Mem& memory, bool verbose = false);
    };

}