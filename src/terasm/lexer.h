#ifndef LEXER_H
#define LEXER_H
#include <string>
#include <map>
#include <vector>
#include "token.h"

namespace termite {
    struct InstrInfo {
        int32_t opcode;
        int num_operands;
    };

    const std::map<std::string, InstrInfo> INSTR_NAMES = {
        { "mov",{ -40, 2 } },
        { "ldt",{ -39, 1 } },
        { "stt",{ -38, 1 } },
        { "xchg",{ -37, 2 } },
        { "push",{ -36, 1 } },
        { "pop",{ -35, 1 } },
        { "pushf",{ -34, 0 } },
        { "popf",{ -33, 0 } },
        { "and",{ -32, 2 } },

        { "or",{ -31, 2 } },
        { "xor",{ -30, 2 } },
        { "shl",{ -29, 2 } },
        { "shr",{ -28, 2 } },
        { "add",{ -27, 2 } },
        { "adc",{ -26, 2 } },
        { "sub",{ -25, 2 } },
        { "sbb",{ -24, 2 } },
        { "mul",{ -23, 1 } },

        { "div",{ -22, 1 } },
        { "neg",{ -21, 1 } },
        { "cmp",{ -20, 2 } },
        { "cst",{ -19, 2 } },
        { "call",{ -18, 1 } },
        { "ret",{ -17, 0 } },
        { "jmp",{ -16, 1 } },
        { "jl",{ -15, 1 } },
        { "jle",{ -14, 1 } },

        { "jg",{ -13, 1 } },
        { "jge",{ -12, 1 } },
        { "je",{ -11, 1 } },
        { "jne",{ -10, 1 } },
        { "jc",{ -9, 1 } },
        { "jnc",{ -8, 1 } },
        { "int",{ -7, 1 } },

        // Reserved for future instructions

        { "fld",{ 17, 1 } },
        { "fst",{ 18, 1 } },
        { "fstp",{ 19, 1 } },
        { "fadd",{ 20, 0 } },
        { "fsub",{ 21, 0 } },
        { "fmul",{ 22, 0 } },

        { "fdiv",{ 23, 0 } },
        { "fsqrt",{ 24, 0 } },
        { "fsin",{ 25, 0 } },
        { "fcos",{ 26, 0 } },
        { "ftan",{ 27, 0 } },
        { "fatan",{ 28, 0 } },
        { "fexp",{ 29, 0 } },
        { "flog",{ 30, 0 } },
        { "fabs",{ 31, 0 } },

        { "ffloor",{ 32, 0 } },
        { "fcmp",{ 33, 0 } },
        { "fcst",{ 34, 1 } },
        { "fild",{ 35, 1 } },
        { "fist",{ 36, 1 } },
        { "fistp",{ 37, 1 } },
        { "fneg",{ 38, 0 } }
    };

    const std::vector<std::string> REG_NAMES = {
        "ax",
        "bx",
        "cx",
        "sp",
        "bp",
        "di",
        "si",
        "dx",
        "ip"
    };

    class Lexer {
    public:
        std::string text{};
        int line;
        int pos;
        char current;
        Lexer();
        Lexer(const std::string& text);
        void advance();
        std::vector<Token> generate_tokens();
        Token generate_identifier();
        Token generate_number();
    };
} // namespace termite

#endif