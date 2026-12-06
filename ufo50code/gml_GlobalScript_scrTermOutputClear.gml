function scrTermOutputClear()
{
    for (var i = 0; i < TERM_LINES; i++)
        termOutput[i] = "............";
    
    return true;
}
