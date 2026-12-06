function string_pad(arg0, arg1)
{
    var getString = arg0;
    var len = arg1;
    var rightSide = true;
    
    while (string_length(getString) < len)
    {
        if (rightSide)
            getString = getString + " ";
        else
            getString = " " + getString;
        
        rightSide = !rightSide;
    }
    
    return getString;
}
