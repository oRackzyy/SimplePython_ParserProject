grammar SimplePython;

//Parser Rules

program
    : (statement NEWLINE* | NEWLINE+)* EOF
    ;

statement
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
    
expression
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
    
BOOLEAN
    : 'True'
    | 'False'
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
