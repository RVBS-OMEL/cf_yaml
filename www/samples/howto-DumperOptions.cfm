<cf_page>

<h1>Json structure of all keys of default dumperOptions :</h1>
<cfoutput>
<pre id="defaultDumperOptionsStructure"></pre>
<script>
var data = #serializeJson(new cfyaml.DumperOptions().getCurrentDumperOptions())#;
document.getElementById('defaultDumperOptionsStructure').innerHTML = JSON.stringify(data, null, 4);
</script>

</cfoutput>
<cfscript>




options = new cfyaml.DumperOptions();
/*
misc = {
    "prettyFlow":true, 
    "allowReadOnlyProperties":false,
    allowUnicode:false,
    linebreak: "platform"
}


options.setOptions(misc);
*/



chr1310 = "#chr(13)##chr(10)#";

snake = new cfyaml.SnakeYaml();
opts = {
            "scalarStyle": "DOUBLE_QUOTED", 
            "flowStyle":"block", 
            "nonPrintableStyle": "ESCAPE",
            "lineBreak": "WIN"
        };


writeOutput( "<h1>Output in yaml of cfyaml.DumperOptions component metadata with default dumper options: </h1>#chr1310##chr1310#" );
writeOutput( "<pre>" );
writeOutput( "//snake = new cfyaml.SnakeYaml();");
writeOutput(chr1310);
writeOutput("//snake.dump( getComponentMetadata('cfyaml.DumperOptions')): ");
writeOutput(chr1310);
writeOutput(chr1310);


writeOutput(snake.dump( getComponentMetadata("cfyaml.DumperOptions")));
writeOutput( "</pre>" );



writeOutput( "<h1>Output in cfyaml of cfyaml.DumperOptions component metadata with custom dumper options: </h1>#chr1310##chr1310#" );
writeOutput( "<pre>" );
writeOutput( "//snake = new cfyaml.SnakeYaml();");
writeOutput(chr1310);
writeOutput("//snake.dump( getComponentMetadata('cfyaml.DumperOptions'), {'scalarStyle': 'DOUBLE_QUOTED', 'flowStyle':'block', 'nonPrintableStyle': 'ESCAPE','lineBreak': 'WIN', 'prettyFlow': true } )");
writeOutput(chr1310);
writeOutput(chr1310);


writeOutput(
    snake.dump( 
        getComponentMetadata("cfyaml.DumperOptions"), 
        {
            "scalarStyle": "DOUBLE_QUOTED", 
            "flowStyle":"block", 
            "nonPrintableStyle": "ESCAPE",
            "lineBreak": "WIN",
            "prettyFlow": true
        }  
    )
);
writeOutput( "</pre>" );

writeOutput(  "<pre>");
options.getAvailableOptions().each(
    (opt)=>{
        
        writeOutput(  "|#opt.key#|#opt.cast#|#arrayToList(opt.allowedValues?:[])#|#chr(13)##chr(10)#");
        
    }
);
writeOutput(  "</pre>");
writeOutput('<h1>All available options for DumperOptions and their allowed values.</h1>')
options.getAvailableOptions().each(
    (opt)=>{
        writeOutput("<h3>#opt.key#<h3>")

        writeOutput("<pre>")
        var avs = opt.allowedValues ?: [];

        if( arrayLen(avs) > 0){
            writeOutput("Allowed values for #opt.key# are :#chr(10)##chr(13)#");
        }else{
            writeOutput("Expected value is of type numeric :#chr(10)##chr(13)#");
            writeOutput("options = new cfyaml.DumperOptions().setOptions({'#opt.key#': num })#chr(10)##chr(13)#")
        }

        avs.each(
            (av)=>{
                switch( opt.cast ){
                    case "boolean":
                        writeOutput("options = new cfyaml.DumperOptions().setOptions({'#opt.key#': #av# })#chr(10)##chr(13)#")
                    break
                    case "string":
                        writeOutput("options = new cfyaml.DumperOptions().setOptions({'#opt.key#': '#av#' })#chr(10)##chr(13)#")
                    break
                }
            }
        );
        
        writeOutput("</pre>")
    }
);


</cfscript>

</cf_page>


                         