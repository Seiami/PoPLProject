## PoPL Project  
Fall 2026  
<br>
 # Overview:  
This project uses ANTLR (ANother Tool for Language Recognition) and Java to parse a basic version of Python code. The complete project is able to recognize simple assignment statements and operations, variable types and lists, conditional statements and blocks (if/elif/else), loops (while/for), nested structures, and comments.  
            &emsp;Arithmetic operators (+, -, *, /, %,)  
            &emsp;Assignment operators (=, +=, -=, *=, /=)  
<br>
# Team members  
This team, SURF + Isaac, includes Charles Bacher, Isaac Dierker, Raquel Fellman, and Max Welge  
<br>
# Requirements  
This project uses ANTLR and Java, both of which must be installed on any system that wishes to run it. The final grammar is defined in Python.g4 with embedded Java code included within to parse Python indentation complexities. ANTLR will generate a lexer and parser from the provided grammar in the form of java files, which can in turn be compiled and run on any input to test it against the grammar.  
<br>
# Dependencies  
- A minimum of Java 11 (new versions preferred). Type ```java -version``` in your terminal to confirm your Java installation and version.
- ANTLR and ANTLR Java Runtime 4.13.2. You can run ```antlr4``` in your terminal to check that ANTLR is installed and working.
<br>

# How to Run the Parser   
To run the parser, first ensure you have the ANTLR 4.13.2 complete JAR (required to do anything in Java with it; contains all necessary tools). This must be in the same directory as the grammar (.g4). You can download the JAR by running the following on the command line:  
 &emsp;```curl.exe -L https://www.antlr.org/download/antlr-4.13.2-complete.jar -o antlr-4.13.2-complete.jar```  
Then, generate the lexer and parser files:  
 &emsp;```java -jar antlr-4.13.2-complete.jar Python3.g4```  
Compile the files:  
    &emsp;On Windows: ```javac -cp ".;antlr-4.13.2-complete.jar" *.java```  
    &emsp;On Max/Linux: ```javac -cp ".:antlr-4.13.2-complete.jar" *.java```  
Finally, to run the parser, run:  
&emsp;```java -cp ".;antlr-4.13.2-complete.jar" org.antlr.v4.gui.TestRig Python3 start <test_code>.py```  
    &emsp;Replace <test_code> with whatever file you would like run the parser on.  
To run the parser with an interactive GUI of the tree it generates, run it with the -gui flag:  
   &emsp; ```java -cp ".;antlr-4.13.2-complete.jar" org.antlr.v4.gui.TestRig Python3 start -gui <test_code>.py```
<br>
## Project Video Demonstration  
Below is a link to a video demo of our project and how to run it:  
    &emsp;https://youtu.be/UBMbhVqzCPM

## References
For this project, we used the following StackOverflow article's Java code to help us detect indentation with our grammar. This covers lines 3-129 in Python3.g4 (everything before "start").  
https://stackoverflow.com/questions/8642154/antlr-what-is-simpliest-way-to-realize-python-like-indent-depending-grammar

