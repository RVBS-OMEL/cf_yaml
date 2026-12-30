<cf_page>
        <h1>
            How to use SnakeYaml.cfc in CFML
        </h1>

        <h3>1. don't forget to register cf_yaml custom tag</h3>

        <pre>
            <code>
            //In your application.cfc file
            this.customTagPaths = "";
            this.customTagPaths = this.customTagPaths.listAppend( expandPath( "/cfyaml/tags/" ) );
            </code>
        </pre>

        <h3>2. Load a Yaml file and convert it to a cf variable.</h3>
        <pre>
            <code>
            
            &lt;cf_yaml action="file2cf" var="myvar" path="#expandPath('./test1.yaml')#"&gt;
            &lt;/cf_yaml&gt;

            or

            &lt;cf_yaml action="file2cf" var="myvar" path="#expandPath('./test1.yaml')#"/&gt;
            

            &lt;cfdump var="#myvar#"&gt;
            </code>
        </pre>

        <cf_yaml action="file2cf" var="myvar" path="#expandPath('./test1.yaml')#">
        </cf_yaml>
        <cfdump var="#myvar#" />


        <h3>3. Convert some Yaml string into a coldfusion variable.</h3>
        <pre><code>
            &lt;cf_yaml action="string2cf" var="myvar" string="firstName: Mario"&gt;
            &lt;/cf_yaml&gt;

            or

            &lt;cf_yaml action="string2cf" var="myvar" string="firstName: Mario"/&gt;
            

            &lt;cfdump var="#myvar#"&gt;
        </code></pre>


        <cf_yaml action="string2cf" var="myvar" string="firstName: Mario">
        </cf_yaml>
        <cfdump var="#myvar#" />


        <h3>4. Convert some coldfusion variable to yaml with default dumper options.</h3>
        <pre>
        &lt;cf_yaml action="cf2yaml" var="myvar" obj="#getComponentMetadata('cfyaml.DumperOptions')#"&gt;
        &lt;/cf_yaml&gt;
        </pre>
        <cf_yaml action="cf2yaml" var="myvar" obj="#getComponentMetadata('cfyaml.DumperOptions')#">
        </cf_yaml>
        <cfoutput>
        <pre id="field1">#myvar#</pre>
        </cfoutput>

        <h3>5. Convert some coldfusion variable to yaml with default dumper options.</h3>
        <pre>
        &lt;cf_yaml action="cf2yaml" 
            var="myvar" 
            obj="#getComponentMetadata('cfyaml.DumperOptions')#"
            dumperOptions = "#{'scalarStyle': 'DOUBLE_QUOTED', 'flowStyle':'block', 'nonPrintableStyle': 'ESCAPE','lineBreak': 'WIN', 'prettyFlow': true }#"
        &gt;
        &lt;/cf_yaml&gt;
        </pre>
        <cf_yaml 
            action="cf2yaml" 
            var="myvar" 
            obj="#getComponentMetadata('cfyaml.DumperOptions')#"
            dumperOptions = "#{'scalarStyle': 'DOUBLE_QUOTED', 'flowStyle':'block', 'nonPrintableStyle': 'ESCAPE','lineBreak': 'WIN', 'prettyFlow': true }#"
        >
        </cf_yaml>
        <cfoutput>
        <pre id="field1">#myvar#</pre>
        </cfoutput>
</cf_page>



