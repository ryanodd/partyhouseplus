function scrStringFormat()
{
    var text = argument[0];
    var escape_open_brace = "{`";
    var escape_close_brace = "`}";
    
    if (string_pos("{}", text))
    {
        for (var i = 0; i < (argument_count - 1); i++)
            text = string_replace(text, "{}", argument[i + 1]);
    }
    
    if (string_pos("{0}", text))
    {
        for (var i = 0; i < (argument_count - 1); i++)
            text = string_replace(text, "{" + string(i) + "}", argument[i + 1]);
    }
    
    if (string_pos("{!", text))
    {
        var count = string_count("{!", text);
        
        for (var i = 0; i < count; i++)
        {
            var variable = string_copy(text, string_pos("{!", text) + 2, string_pos("!}", text) - string_pos("{!", text) - 2);
            text = string_replace(text, "{!" + variable + "!}", string(variable_instance_get(id, variable)));
        }
    }
    
    return string(text);
}
