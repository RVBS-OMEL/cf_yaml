<cfscript>

if( ! thistag.hasEndTag || thistag.executionMode == "end" ){

    
    
    switch( attributes.action ?: "" ){

        case "file2cf":

            thistag.generatedContent="";

            if( ! structKeyExists( attributes, 'var' ) || ! structKeyExists( attributes, 'path' ) ){
                 throw( 
                    type="CF_YAML.validation",  
                    message="CFYAML needs both attributes 'path' and 'variable' when using action='file2cf'" 
                )
            }

            caller[ attributes['var'] ] = new cfyaml.SnakeYaml().fromFile( attributes['path'] );

        break;

        case "string2cf":

            if( ! structKeyExists( attributes, 'var' ) || ! structKeyExists( attributes, 'string' ) ){
                 throw( 
                    type="CF_YAML.validation",  
                    message="CFYAML needs both attributes 'path' and 'string' when using action='string2cf'" 
                )
            }

            caller[ attributes['var'] ] = new cfyaml.SnakeYaml().fromString( attributes['string'] );
        break;

        case "cf2yaml":
            if( structKeyExists( attributes, "dumperOptions" ) ){

                caller[ attributes['var'] ] = new cfyaml.SnakeYaml().dump( attributes['obj'], attributes.dumperOptions );
            }else{
                
                caller[ attributes['var'] ] = new cfyaml.SnakeYaml().dump( attributes['obj'] );
            }
            
        break;

        default:
            throw( 
                type="CF_YAML.validation",  
                message="CFYAML needs action attribute [file2cf|string2cf|cf2yaml]" )
        break;

    }


}

</cfscript>