#ifndef GENERATOR_H
#define GENERATOR_H

#include <string>
#include <memory>
#include <sstream>
#include "static_type.h"
#include "symbol_table.h"
#include "node.h"

namespace anthill {
    extern std::vector<std::string> arg_regs;
    class Generator {
    protected:
        int label_id = 1;
        int addr_counter = 10000;
        int func_addr_counter = 0;
        std::string current_func_name = "";
        int alloc_label();
        void set_var(const std::shared_ptr<StaticType>& var_type, const std::string& addr);
        std::string alloc_addr(const std::shared_ptr<NonFuncType>& type, const std::shared_ptr<SymbolTable>& symbol_table, bool always_global = false);
        void trunc_to_8_trits();
        void check_type(const std::shared_ptr<NonFuncType>& expected_type, const std::shared_ptr<NonFuncType>& real_type, int line, const std::string& specific_error);
        // Makes it so that if ax register was positive, it becomes 1, if ax was 0, it stays 0, if ax was negative, it becomes -1
        void collapse_ax_to_trit();
    public:
        std::string file;
        std::shared_ptr<SymbolTable> global_scope;
        std::ostringstream asm_stream;
        Generator(const std::string& file, const std::shared_ptr<SymbolTable>& global_scope);
        // The no_gen argument is just a cheap hack I needed for assignments and function definitions, it is ignored in everything except visit_ident_node
        std::shared_ptr<StaticType> visit(const std::shared_ptr<Node>& node, const std::shared_ptr<SymbolTable>& symbol_table, bool no_gen = false);
        std::shared_ptr<StaticType> visit_char_node(const std::shared_ptr<CharNode>& node, const std::shared_ptr<SymbolTable>& symbol_table);
        std::shared_ptr<StaticType> visit_num_node(const std::shared_ptr<NumNode>& node, const std::shared_ptr<SymbolTable>& symbol_table);
        std::shared_ptr<StaticType> visit_str_node(const std::shared_ptr<StrNode>& node, const std::shared_ptr<SymbolTable>& symbol_table);
        std::shared_ptr<StaticType> visit_ident_node(const std::shared_ptr<IdentNode>& node, const std::shared_ptr<SymbolTable>& symbol_table, bool no_gen = false);
        std::shared_ptr<StaticType> visit_cast_node(const std::shared_ptr<CastNode>& node, const std::shared_ptr<SymbolTable>& symbol_table);
        std::shared_ptr<StaticType> visit_call_node(const std::shared_ptr<CallNode>& node, const std::shared_ptr<SymbolTable>& symbol_table);
        std::shared_ptr<StaticType> visit_postfix_node(const std::shared_ptr<PostfixNode>& node, const std::shared_ptr<SymbolTable>& symbol_table);
        std::shared_ptr<StaticType> visit_prefix_node(const std::shared_ptr<PrefixNode>& node, const std::shared_ptr<SymbolTable>& symbol_table);
        std::shared_ptr<StaticType> visit_bin_op_node(const std::shared_ptr<BinOpNode>& node, const std::shared_ptr<SymbolTable>& symbol_table);
        std::shared_ptr<StaticType> visit_assign_node(const std::shared_ptr<AssignNode>& node, const std::shared_ptr<SymbolTable>& symbol_table);
        std::shared_ptr<StaticType> visit_var_def_node(const std::shared_ptr<VarDefNode>& node, const std::shared_ptr<SymbolTable>& symbol_table);
        std::shared_ptr<StaticType> visit_block_node(const std::shared_ptr<BlockNode>& node, const std::shared_ptr<SymbolTable>& symbol_table);
        std::shared_ptr<StaticType> visit_if_node(const std::shared_ptr<IfNode>& node, const std::shared_ptr<SymbolTable>& symbol_table);
        std::shared_ptr<StaticType> visit_while_node(const std::shared_ptr<WhileNode>& node, const std::shared_ptr<SymbolTable>& symbol_table);
        std::shared_ptr<StaticType> visit_for_node(const std::shared_ptr<ForNode>& node, const std::shared_ptr<SymbolTable>& symbol_table);
        std::shared_ptr<StaticType> visit_continue_node(const std::shared_ptr<ContinueNode>& node, const std::shared_ptr<SymbolTable>& symbol_table);
        std::shared_ptr<StaticType> visit_break_node(const std::shared_ptr<BreakNode>& node, const std::shared_ptr<SymbolTable>& symbol_table);
        std::shared_ptr<StaticType> visit_func_def_node(const std::shared_ptr<FuncDefNode>& node, const std::shared_ptr<SymbolTable>& symbol_table);
        std::shared_ptr<StaticType> visit_return_node(const std::shared_ptr<ReturnNode>& node, const std::shared_ptr<SymbolTable>& symbol_table);
        std::shared_ptr<StaticType> visit_enum_node(const std::shared_ptr<EnumNode>& node, const std::shared_ptr<SymbolTable>& symbol_table);
        std::shared_ptr<StaticType> visit_include_node(const std::shared_ptr<IncludeNode>& node, const std::shared_ptr<SymbolTable>& symbol_table);
        std::shared_ptr<StaticType> visit_stmt_list_node(const std::shared_ptr<StmtListNode>& node, const std::shared_ptr<SymbolTable>& symbol_table);

    };
}

#endif