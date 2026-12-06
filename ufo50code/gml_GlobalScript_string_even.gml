function string_even(arg0, arg1)
{
    var getString = arg0;
    
    if ((string_length(getString) % 2) == 0)
        return getString;
    
    if (arg1 == 0)
    {
        return " " + getString;
    }
    else if (arg1 == 1)
    {
        return getString + " ";
    }
    else if (arg1 == 2)
    {
        var foundSpace = false;
        
        for (var cc = 1; cc < string_length(getString); cc++)
        {
            if (string_char_at(getString, cc) == " ")
            {
                foundSpace = true;
                getString = string_insert(" ", getString, cc);
                break;
            }
        }
        
        if (!foundSpace)
            getString = " " + getString;
        
        return getString;
    }
    else
    {
        var foundSpace = false;
        var cc = string_length(getString);
        
        while (cc > 1)
        {
            if (string_char_at(getString, cc) == " ")
            {
                foundSpace = true;
                getString = string_insert(" ", getString, cc);
                break;
            }
            
            cc--;
        }
        
        if (!foundSpace)
            getString = getString + " ";
        
        return getString;
    }
}
