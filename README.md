### PoPL Project
Fall 2026

 ## Overview: 
This project uses ANTLR (ANother Tool for Language Recognition) and Java to parse a basic version of Python code. The complete project is able to recognize simple assignment statements and operations, conditional statements and blocks (if/elif/else), loops (while/for), nested structures, and comments.
            Arithmetic operators (+, -, *, /, %,)
            Assignment operators (=, +=, -=, *=, /=)

## Team members
This team, SURF + Isaac, includes Charles Bacher, Isaac Dierker, Raquel Fellman, and Max Welge

## Requirements
Include the requirements that are required for your parser. For example, what are the steps for the setup, what are the versions of the required libraries, and what environment is needed?

This project uses ANTLR and Java, both of which must be installed on any system that wishes to run it. The final grammar is defined in Python.g4 with Java code included within. ANTLR will generate a lexer and parser from the provided grammar in the form of java files, which can in turn be compiled and run on any input to test it against the grammar.

# Dependencies
- A minimum of Java 11 (new versions preferred)
- ANTLR and ANTLR Java Runtime 4.13.2

## How to Run the Parser
To run the parser, first ensure you have the ANTLR 4.13.2 complete JAR (required to do anything in Java with it; contains all necessary tools). This must be in the same directory as the grammar (.g4). You can download the JAR by running the following on the command line:
    ```curl.exe -L https://www.antlr.org/download/antlr-4.13.2-complete.jar -o antlr-4.13.2-complete.jar```
Then, generate the lexer and parser files:
    ```java -jar antlr-4.13.2-complete.jar Python3.g4```
Compile the files:
    On Windows: ```javac -cp ".;antlr-4.13.2-complete.jar" *.java```
    On Max/Linux: ```javac -cp ".:antlr-4.13.2-complete.jar" *.java```
Finally, to run the parser, run:
```java -cp ".;antlr-4.13.2-complete.jar" org.antlr.v4.gui.TestRig Python3 start <test_code>.py```
    Replace <test_code> with whatever file you would like run the parser on.
To run the parser with an interactive GUI of the tree it generates, run it with the -gui flag:
    ```java -cp ".;antlr-4.13.2-complete.jar" org.antlr.v4.gui.TestRig Python3 start -gui <test_code>.py```

## Project Video Demonstration
Below is a link to a video demo of our project and how to run it:
    <INSERT LINK>
