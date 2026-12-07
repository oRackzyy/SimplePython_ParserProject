grammar SimplePython;

//Parser Rules

//Updated program rule
program
    : NEWLINE*
      (statement (NEWLINE+ statement)* NEWLINE*)?
      EOF
    ;

statement
    : simpleStatement
    | ifStatement
    ;

simpleStatement
    : assignment
    | combinedAssignment
    ;
    
assignment
    : IDENTIFIER '=' expression
    ;
    
combinedAssignment
    : IDENTIFIER combinedOperator expression
    ;
    
combinedOperator
    : '+='
    | '-='
    | '*='
    | '/='
    ;
    
//Conditional Statements and Blocks
ifStatement
    : 'if' expression ':' block
      (NEWLINE+ 'elif' expression ':' block)*
      (NEWLINE+ 'else' ':' block)?
    ;

block
    : NEWLINE* INDENTED_NEWLINE simpleStatement
      (NEWLINE* INDENTED_NEWLINE simpleStatement)*
    ;

//Logical Expression Rules
expression
    : orExpression
    ;

orExpression
    : andExpression ('or' andExpression)*
    ;

andExpression
    : notExpression ('and' notExpression)*
    ;

notExpression
    : 'not' notExpression
    | comparison
    ;

//Comparison rules
comparison
    : arithmeticExpression
      (comparisonOperator arithmeticExpression)*
    ;

comparisonOperator
    : '>'
    | '<'
    | '>='
    | '<='
    | '=='
    | '!='
    ;

arithmeticExpression
    : term (('+' | '-') term)*
    ;
    
term
    : factor (('*' | '/' | '%') factor)*
    ;
    
factor
    : NUMBER
    | STRING
    | BOOLEAN
    | IDENTIFIER
    | list
    | '(' expression ')'
    | '-' factor
    | '+' factor
    ;
    
list
    : '[' (expression (',' expression)* ','?)? ']'
    ;

//Lexer Rules

//Moved boolean to top to make sure True or False do not act as variables
BOOLEAN
    : 'True'
    | 'False'
    ;

IDENTIFIER
    : [a-zA-Z_] [a-zA-Z_0-9]*
    ;
    
NUMBER
    : [0-9]+ ('.' [0-9]+)?
    ;

STRING
    : '"' .*? '"'
    | '\'' .*? '\''
    ;

//Allows the use of conditional statements
INDENTED_NEWLINE
    : '\r'? '\n' [ \t]+
    ;
    
NEWLINE
    : '\r'? '\n'
    ;
    
WS
    : [ \t]+ -> skip
    ;
    
COMMENT
    : '#' ~[\r\n]* -> skip
    ;
