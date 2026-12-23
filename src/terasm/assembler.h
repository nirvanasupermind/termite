#ifndef ASSEMBLER_H
#define ASSEMBLER_H
#include <string>
#include <vector>
#include <map>
#include <utility>
#include "token.h"
#include "../core/word.h"

namespace termite {
    class Assembler {
    public:
        std::vector<Token> tokens{};
        int pos;
        Token current;
        std::vector<Word> code{};
        std::map<std::string, Word> labels{};
        Assembler(const std::vector<Token>& tokens);
        // uint8_t int_to_bct(int val) const;
        void label_pass();
        void error() const;
        void advance();
        void assemble_program();
        void assemble_label_instr();
        void assemble_instr();
        std::vector<Word> assemble_operand();
        void assemble_zero_operand_instr(int32_t opcode);
        void assemble_one_operand_instr(int32_t opcode);
        void assemble_two_operand_instr(int32_t opcode);
    };
} // namespace termite

#endif