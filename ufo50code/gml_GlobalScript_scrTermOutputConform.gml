function scrTermOutputConform()
{
    for (var i = 0; i < TERM_LINES; i++)
    {
        for (var j = 0; j < TERM_LINE_LENGTH; j++)
            termOutput[i] += ".";
        
        termOutput[i] = string_copy(termOutput[i], 1, TERM_LINE_LENGTH);
    }
    
    return true;
}
