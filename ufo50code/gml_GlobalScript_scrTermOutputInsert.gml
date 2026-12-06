function scrTermOutputInsert()
{
    var index;
    
    if (argument_count < 3)
        index = irandom_range(1, TERM_LINE_LENGTH);
    else
        index = argument[2];
    
    var line;
    
    if (argument_count < 2)
    {
        line = irandom_range(0, TERM_LINES - 1);
    }
    else
    {
        if (argument[1] < 0 || argument[1] >= TERM_LINES)
            exit;
        
        line = argument[1];
    }
    
    if (argument_count < 2)
        newText = "." + argument[0] + ".";
    
    var newText = argument[0];
    var n = 1;
    
    repeat (string_length(newText))
    {
        var currChar = string_char_at(newText, n);
        termOutput[line] = string_delete(termOutput[line], index, 1);
        termOutput[line] = string_insert(currChar, termOutput[line], index);
        index++;
        
        if (index > TERM_LINE_LENGTH)
        {
            index = 1;
            line++;
            
            if (line >= TERM_LINES)
                exit;
        }
        
        n++;
    }
    
    scrTermOutputConform();
}
