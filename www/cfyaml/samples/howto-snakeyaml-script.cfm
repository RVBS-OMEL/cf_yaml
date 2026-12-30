<cf_page>
<h1>1 : Get a cfml variable from a yaml file</h1>

<pre>
snake = new cfyaml.SnakeYaml();
cfvarFromYaml = snake.fromFile( expandPath("./test1.yaml") );
writeDump(cfvarFromYaml);

content of ./test1.yaml is :

last_name: Doe
first_name: Jane
age: 28
</pre>

<cfscript>
    snake = new cfyaml.SnakeYaml();
    cfvarFromYaml = snake.fromFile( expandPath("./test1.yaml") );
    writeDump(cfvarFromYaml);
</cfscript>


<h1>2 : Get a cfml variable from a yaml string</h1>
<pre>
    snake = new cfyaml.SnakeYaml();
    cfvarFromYaml = snake.fromString( "firstName: Mario" );
    writeDump(cfvarFromYaml);
</pre>

<cfscript>
    //snake = new cfyaml.SnakeYaml();
    //Here we have 1 structure
    cfvarFromYaml = snake.fromString( "firstName: Mario" );
    writeDump(cfvarFromYaml);

</cfscript>

<pre>
    snake = new cfyaml.SnakeYaml();
    //Here we have an array of 1 structure
    cfvarFromYaml = snake.fromString( "- firstName: Mario" );
    writeDump(cfvarFromYaml);
</pre>

<cfscript>
    cfvarFromYaml = snake.fromString( "- firstName: Mario" );
    writeDump(cfvarFromYaml);
</cfscript>




<h1>3 : Get a yaml string from a coldfusion variable with default dumper options</h1>
<pre>
    snake = new cfyaml.SnakeYaml();
    yamlString = snake.dump( getComponentMetadata( "cfyaml.DumperOptions" ) );
    writeDump(yamlString);
</pre>

<cfscript>
    snake = new cfyaml.SnakeYaml();
    yamlString = snake.dump( getComponentMetadata( "cfyaml.DumperOptions" ) );
    writeOutput("<pre>");
    writeDump(yamlString);
    writeOutput("</pre>");

</cfscript>




<h1>4 : Get a yaml string from a coldfusion variable with custom dumper options</h1>
<pre>
    snake = new cfyaml.SnakeYaml();
    yamlString = snake.dump( 
        getComponentMetadata( "cfyaml.DumperOptions" ),
        {"scalarStyle": "DOUBLE_QUOTED", "flowStyle":"block", "nonPrintableStyle": "ESCAPE", "lineBreak": "WIN", "prettyFlow": true}
    );
    writeDump(yamlString);
</pre>

<cfscript>
    snake = new cfyaml.SnakeYaml();
    yamlString = snake.dump( 
        getComponentMetadata( "cfyaml.DumperOptions" ) 
        , {"scalarStyle": "DOUBLE_QUOTED", "flowStyle":"block", "nonPrintableStyle": "ESCAPE", "lineBreak": "WIN", "prettyFlow": true}
    );
    writeOutput("<pre>");
    writeDump(yamlString);
    writeOutput("</pre>");

</cfscript>
</cf_page>



