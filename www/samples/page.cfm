<cfif thistag.executionMode eq "start">
<html>
    <head>

        <style>
            body, pre, h3, code{
                font-family:verdana;
                font-size:11px;
            }

            body{
                padding-left : 30px;
                padding-right : 30px;
            }

            pre{
                background-color: lightgrey;
                padding : 10px 10px 10px 10px;
            }
        </style> 

    </head>
    <body>
        <div>
            <a href="./howto-snakeyaml-script.cfm">How to use cfyaml.SnakeYAML component.</a>&nbsp;|&nbsp;
            <a href="./howto-snakeyaml-cfml.cfm">How to use cf_yaml custom tag.</a>&nbsp;|&nbsp;
            <a href="./howto-DumperOptions.cfm">How to use DumperOptions</a>&nbsp;|&nbsp;
            <a href="../docs/javadoc">Javadoc</a>&nbsp;|&nbsp;
        </div>
<cfelse>
    <cfoutput>#thistag.generatedContent#</cfoutput>
    </body>
</html>
</cfif>