## CF_YAML
### Description
cf_yaml helps you use YAML within coldfusion applications.
It integrates SnakeYaml library. [Click here](https://mvnrepository.com/artifact/org.yaml/snakeyaml) for more information on SnakeYAML


### Installation

1. Copy paste the folder called cfyaml at the root of your website.
```javascript
You have this folders at your own website root 
/YOUR_WEBSITE_ROOT
/YOUR_WEBSITE_ROOT/cfyaml/DumperOptions.cfc
/YOUR_WEBSITE_ROOT/cfyaml/SnakeYaml.cfc
/YOUR_WEBSITE_ROOT/cfyaml/libs/snakeyaml/current/
/YOUR_WEBSITE_ROOT/cfyaml/tags/yaml.cfm

```


2. Modify your Application.cfc in order for your code to find the java libraries and cf_yaml custom tag.
```javascript
//Application.cfc

this.javaSettings = {
    loadPaths: [
        expandPath( "/cfyaml/libs/snakeyaml/current/" ),
    ],
    loadColdFusionClassPath: true,
    reloadOnChange: true,
    watchInterval: 5,
    watchExtensions: "jar,class"
};

//If you want to use the cfml syntax, you need to add this also :
this.customTagPaths = "";
this.customTagPaths = this.customTagPaths.listAppend( expandPath( "/cfyaml/tags/" ) );

```

### CFSCRIPT syntax
##### Read a yaml file and convert into a cf variable

```yaml
#content of test1.yaml
last_name: Doe
first_name: Jane
age: 28
```

```javascript
//Read a YAML and convert it into a Coldfusion variable
snake = new cfyaml.SnakeYaml();
//or old fashion
//snake = createObject("component", "cfyaml.SnakeYaml").init();

cfvarFromYaml = snake.fromFile( expandPath("./test1.yaml") );

//Returns a struct from file content
isStruct(cfvarFromYaml) ? true
structKeyArray( cfvarFromYaml ).len() ? 3 => true
structKeyExixts( cfvarFromYaml, "last_name" ) &&  cfvarFromYaml["last_name"] == "Doe" ==> true
structKeyExixts( cfvarFromYaml, "first_name" ) &&  cfvarFromYaml["first_name"] == "Jane" ==> true
structKeyExixts( cfvarFromYaml, "age" ) &&  cfvarFromYaml["age"] == "28" ==> true
```


##### Parse a yaml string to a cf variable

```javascript
//Here we have 1 structure {"firstName": "Mario"}
snake = new cfyaml.SnakeYaml();
cfvarFromYaml = snake.fromString( "firstName: Mario" );
writeDump(cfvarFromYaml);
```

```javascript
snake = new cfyaml.SnakeYaml();
//Here we have an array of 1 structure [{"firstName": "Mario"}]
cfvarFromYaml = snake.fromString( "- firstName: Mario" );
writeDump(cfvarFromYaml);
```

##### Generates a yaml string from a cf variable with default dumper options
```javascript
snake = new cfyaml.SnakeYaml();
sampleData = getComponentMetadata( "cfyaml.DumperOptions" ); 
//sampleData could be whatever you want 
//(here a struct containing a component metadata)
yamlString = snake.dump( sampleData );
```

##### Generates a yaml string from a cf variable with custom dumper options
```javascript
snake = new cfyaml.SnakeYaml();
sampleData = getComponentMetadata( "cfyaml.DumperOptions" ); 
//sampleData could be whatever you want 
//(here a struct containing a component metadata)
yamlString = snake.dump( 
    sampleData,
    {
        "scalarStyle": "DOUBLE_QUOTED", 
        "flowStyle":"block", 
        "nonPrintableStyle": "ESCAPE", 
        "lineBreak": "WIN", 
        "prettyFlow": true
    }
);
writeDump(yamlString);
```
##### DumperOptions configuration

When calling SnakeYaml.dump( required any data, struct <b>options</b> ), the optional "options" argument is a struct you can build from all key value pairs from the table below :
For more information on these options, check SnakeYAML javadoc.

| key | type | allowed values |
|:-------------- |:--------| --------|
|prettyFlow|boolean|true,false|
|allowReadOnlyProperties|boolean|true,false|
|allowUnicode|boolean|true,false|
|canonical|boolean|true,false|
|dereferenceAliases|boolean|true,false|
|explicitEnd|boolean|true,false|
|explicitStart|boolean|true,false|
|indent|int||
|indentWithIndicator|boolean|true,false|
|indicatorIndent|int||
|maxSimpleKeyLength|int||
|processComments|boolean|true,false|
|splitLines|boolean|true,false|
|bestWidth|int||
|scalarStyle|string|DOUBLE_QUOTED,FOLDED,JSON_SCALAR_STYLE,LITERAL,PLAIN,SINGLE_QUOTED|
|flowStyle|string|AUTO,BLOCK,FLOW|
|nonPrintableStyle|string|BINARY,ESCAPE|
|lineBreak|string|MAC,WIN,UNIX,PLATFORM|


#### CFML syntax
```xml
<!--- Reads ./test1.yaml file and converts it to a cfml variable called myvar--->
<cf_yaml action="file2cf" var="myvar" path="#expandPath('./test1.yaml')#">
</cf_yaml>
<cfdump var="#myvar#" />
```



### How to convert a Yaml String into a Coldfusion variable.
```javascript
//Read a YAML String and convert it into a Coldfusion variable
//get an instance
snake = new cfyaml.SnakeYaml();

//get a coldfusion variable from provided string [ here will return a CF structure ]
cfvarFromYaml = snake.fromString( "firstName: John" );
```