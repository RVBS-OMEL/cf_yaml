component{
    

    public SnakeYaml function init(){
        return this;
    }

    public any function newInstance()
    hint="Creates a java instance of snake yaml (which is not thread safe)"
    {
        return createObject("java", "org.yaml.snakeyaml.Yaml").init();
    }

    public any function newInstanceWithOptions(
        required DumperOptions options
    )
    hint="Creates a java instance of snake yaml (which is not thread safe) with some dumper options"
    {
        return createObject("java", "org.yaml.snakeyaml.Yaml").init( options.unwrap() );
    }

    public any function fromFile(
        required string filePath
    )
    hint="Generates a coldfusion variable from the content of a file given its path."
    {
        var yamlString = fileRead( arguments.filePath );
        return this.newInstance().load( local.yamlString );
    }

    public any function fromString(
        required string yamlString
    )
    hint="Generates a coldfusion variable from a YAML string."
    {

        //org.yaml.snakeyaml.Yaml is not thread safe.
        //it needs to be created at each use.
        return this.newInstance().load( arguments.yamlString );
    }

    public string function dump( required any object, struct options={} ){

        if( structIsEmpty( arguments.options ) ){
            return this.newInstance().dump(arguments.object);
        }
        
        return this.newInstanceWithOptions( new DumperOptions().setOptions( arguments.options ) ).dump(arguments.object);
    }

}