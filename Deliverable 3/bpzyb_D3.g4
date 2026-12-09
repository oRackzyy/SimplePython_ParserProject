grammar SimplePython;

//Parser Rules

program
    : NEWLINE*
      (statement (NEWLINE+ statement)* NEWLINE*)? EOF
    ;

statement
    : simpleStatement
    | ifStatement
    | elifStatement
    | elseStatement
    | whileStatement
    | forStatement
    ;

simpleStatement
    : (assignment | combinedAssignment)
      (';' (assignment | combinedAssignment))* ';'?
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
    
//Conditional Statements
ifStatement
    : 'if' expression ':'
    ;
    
elifStatement
    : 'elif' expression ':'
    ;

elseStatement
    : 'else' ':'
    ;
    
//Loops
whileStatement
    : 'while' expression ':'
    ;

forStatement
    : 'for' IDENTIFIER 'in' expression ':'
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
    | functionCall
    | IDENTIFIER
    | list
    | '(' expression ')'
    | '-' factor
    | '+' factor
    ;
    
list
    : '[' (expression (',' expression)* ','?)? ']'
    ;
    
functionCall
    : IDENTIFIER '(' (expression (',' expression)*)? ')'
    ;

//Lexer Rules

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
    : '"' ('\\' . | ~["\\\r\n])* '"'
    | '\'' ('\\' . | ~['\\\r\n])* '\''
    ;

MULTILINE_COMMENT
    : ( '\'\'\'' .*? '\'\'\''
      | '"""' .*? '"""'
      ) -> skip
    ;
    
COMMENT
    : '#' ~[\r\n]* -> skip
    ;
    
NEWLINE
    : '\r'? '\n'
    ;
    
WS
    : [ \t]+ -> skip
    ;
