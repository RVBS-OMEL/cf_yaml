component{

    static{
        static.CLASSPATH_DUMPEROPTIONS                      = "org.yaml.snakeyaml.DumperOptions";
        static.CLASSPATH_DUMPEROPTIONS_LINEBREAK            = "org.yaml.snakeyaml.DumperOptions$LineBreak";
        static.CLASSPATH_DUMPEROPTIONS_FLOWSTYLE            = "org.yaml.snakeyaml.DumperOptions$FlowStyle";
        static.CLASSPATH_DUMPEROPTIONS_SCALARSTYLE          = "org.yaml.snakeyaml.DumperOptions$ScalarStyle";
        static.CLASSPATH_DUMPEROPTIONS_NONPRINTABLESTYLE    = "org.yaml.snakeyaml.DumperOptions$NonPrintableStyle";
        static.CLASSPATH_DUMPEROPTIONS_VERSION              = "org.yaml.snakeyaml.DumperOptions$Version";
    }

    public DumperOptions function init(){
        variables.dumperOptions = static.new();
        return this;
    }

    public static any function new(){
        return createObject("java", static.CLASSPATH_DUMPEROPTIONS ).init();
    }

    public any function unwrap(){
        return variables.dumperOptions;
    }

    public struct function getCurrentDumperOptions(){
        return this.getAvailableOptions().reduce(
            (res, o)=>{
                var val = unwrap()[ o['getter'] ]();
                if( o.type == "complex"  ) {
                    val = val.name();
                }
                res.put( o.key, val  );
                return res;
            },
            {}
        )
    }

    public array function getAvailableOptions(){
        return [
            {"type":"simple", "key": "prettyFlow", "setter":"setPrettyFlow", "getter":"isPrettyFlow", "cast":"boolean", "allowedValues"=[true,false]},
            {"type":"simple", "key": "allowReadOnlyProperties", "setter":"setAllowReadOnlyProperties", "getter":"isAllowReadOnlyProperties", "cast":"boolean", "allowedValues"=[true,false]},
            {"type":"simple", "key": "allowUnicode", "setter":"setAllowUnicode","getter":"isAllowUnicode", "cast":"boolean", "allowedValues"=[true,false]},
            {"type":"simple", "key": "canonical", "setter":"setCanonical","getter":"isCanonical", "cast":"boolean", "allowedValues"=[true,false]},
            {"type":"simple", "key": "dereferenceAliases", "setter":"setDereferenceAliases", "getter":"isDereferenceAliases", "cast":"boolean", "allowedValues"=[true,false]},
            {"type":"simple", "key": "explicitEnd", "setter":"setExplicitEnd", "getter":"isExplicitEnd", "cast":"boolean", "allowedValues"=[true,false]},
            {"type":"simple", "key": "explicitStart", "setter":"setExplicitStart", "getter":"isExplicitStart", "cast":"boolean", "allowedValues"=[true,false]},
            {"type":"simple", "key": "indent", "setter":"setIndent​", "getter":"getIndent","cast":"int"},
            {"type":"simple", "key": "indentWithIndicator", "setter":"setIndentWithIndicator​", "getter":"getIndentWithIndicator","cast":"boolean", "allowedValues"=[true,false]},
            {"type":"simple", "key": "indicatorIndent", "setter":"setIndicatorIndent", "getter":"getIndicatorIndent","cast":"int"},
            {"type":"simple", "key": "maxSimpleKeyLength", "setter":"setMaxSimpleKeyLength", "getter":"getMaxSimpleKeyLength", "cast":"int"},
            {"type":"simple", "key": "processComments", "setter":"setProcessComments", "getter":"isProcessComments", "cast":"boolean", "allowedValues"=[true,false]},
            {"type":"simple", "key": "splitLines", "setter":"setSplitLines", "getter":"getSplitLines", "cast":"boolean", "allowedValues"=[true,false]},
            {"type":"simple", "key": "bestWidth", "setter":"setWidth","getter":"getWidth", "cast":"int"},
            
            {"type":"complex", "key": "scalarStyle", 
                "setter":"setDefaultScalarStyle", "getter":"getDefaultScalarStyle", "cast":"string", 
                "allowedValues"=["DOUBLE_QUOTED","FOLDED","JSON_SCALAR_STYLE","LITERAL","PLAIN","SINGLE_QUOTED"],
                "class": static.CLASSPATH_DUMPEROPTIONS_SCALARSTYLE
            },
            {"type":"complex", "key": "flowStyle", "setter":"setDefaultFlowStyle", "getter":"getDefaultFlowStyle", "cast":"string", 
                "allowedValues"=["AUTO", "BLOCK", "FLOW"],
                "class": static.CLASSPATH_DUMPEROPTIONS_FLOWSTYLE

            },
            {"type":"complex", "key": "nonPrintableStyle", "setter":"setNonPrintableStyle", "getter":"getNonPrintableStyle", "cast":"string", 
                "allowedValues"=["BINARY","ESCAPE"],
                "class": static.CLASSPATH_DUMPEROPTIONS_NONPRINTABLESTYLE
            },
            {"type":"complex", "key": "lineBreak", "setter":"setLineBreak", "getter":"getLineBreak", "cast":"string", 
                "allowedValues"=["MAC","WIN","UNIX","PLATFORM"],
                class: static.CLASSPATH_DUMPEROPTIONS_LINEBREAK
            },
            //{"type":"complex", "key": "version", "setter":"setVersion", "getter":"getVersion", "cast":"", "allowedValues"=["V1_0","V1_1"]}
        ];
    }


    public DumperOptions function setOptions(
        struct options = {}
    ){

        this.getAvailableOptions()
        .each(
            (opt) => {
                if( structKeyExists( options, arguments.opt.key ) ){
                    if( opt.type=="simple" ){
                        this.unwrap()[ arguments.opt['setter'] ]( javacast( arguments.opt['cast'], options[ arguments.opt['key'] ] ) );
                    }else{
                        this.setComplexOption( options[ arguments.opt['key'] ], opt );
                    }                    
                }
            }
        );
        
        return this;
    }

    public DumperOptions function setComplexOption( 
        required string value, 
        required struct option
    ){
        

        if( arrayFindNoCase( arguments.option.allowedValues, arguments.value ) ){

            if( arguments.option.key == "linebreak" && arguments.value == 'PLATFORM' ){
                var val = createObject("java", option['class'] ).getPlatformLineBreak();
            }else{
                var val = createObject("java", option['class'] ).valueOf( ucase(arguments.value) )
            }
            unwrap()[ option['setter'] ]( val );
            
        }else{
            throw( 
                type="CFYAML.DUMPEROPTIONS.INVALID_COMPLEX_OPTION_VALUE", 
                message="Allowed values for #option.key# are #arrayToList(option.allowedValues)#."
            );
        }

        return this;        
    }
    
}