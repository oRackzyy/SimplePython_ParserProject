# SimplePython Parser Project
This project involves developing a parser for a simple version of the Python Programming language using ANTLR4.

The parser uses a Context-Free Grammar to define syntax rules that help to implement the required Python features.  

The purpose of this project is to show how a programming language parser recognizes valid syntax and then generates a parse tree that represents the structure of the input code.  

The parser itself only can perform lexical and syntactic analysis. It does not actually execute any of the Python code given.  

Video Demo Link: https://youtu.be/a8j4Rp5-qdk?si=-SFfDUOUVs4u5Jbx

## Team Members
- Braeden Penrod

## Technical Requirements
- ANTLR4
  - Used to define the grammar and perform the analysis  

- ANTLR Lab
  - Browser-based development environment used for actually testing the grammar and creating parse trees  

- Python 3.x Syntax
  - Language subset supported by the parser  

- Visual Studio Code
  - Used to create and edit the grammar file

## Software Requirements
- Operating System: Windows, macOS, or Linux
- Web Browser: Google Chrome, Microsoft Edge, or any other modern browser
- ANTLR: Version 4 or higher
- ANTLR Lab: http://lab.antlr.org/

Since the ANTLR lab is browser-based, there is no need for any additional libraries or installations to use this parser.  

## Project Files
- *.g4
  - Contains the lexer and parser rules (for each deliverable) that defines the rules for the given Python input code
- *.svg
  - Contains an image of the parse tree (for each deliverable) from the provided input code at each deliverable
- *.py
  - Contains the given input code files to be processed by the parser
 
## How to Run the Parser

### Step 1: Open ANTLR Lab
Go to http://lab.antlr.org/ using a web browser

### Step 2: Load the grammar
Open one of the .g4 files in a text editor like Visual Studio Code and copy its contents into the Parser section of the lab

### Step 3: Delete the Lexer Section
On the ANTLR lab there are two tabs: a lexer section and a parser section  
For this to work successfully, you will need to delete the contents inside of the lexer section and leave it blank

### Step 4: Check the Start Rule
Make sure the parser's start rule on the right-hand side is set to _Program_  
This allows the parser to analyze the input code as a Python-style program

### Step 5: Enter the Python input
Copy the provided Python input code into the input section of the lab

### Step 6: Run the Parser
Click the green _Run_ button and the parser will come to life
If the input matches the grammar, a parse tree will be generated without syntax errors

### Step 7: View the Parse Tree
Look at the parse tree and make sure that the input statements and expressions are recognized correctly  
If you would like, ANTLR Lab also has the ability to save an image of the parse tree to your computer by right-clicking on it
