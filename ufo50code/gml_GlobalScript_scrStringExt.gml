function scrStringExt(arg0, arg1, arg2, arg3)
{
    var returnString = scrString(arg0);
    returnString = string_replace_all(returnString, "*", string(arg1));
    
    if (arg3 > 0)
        returnString = string_even(returnString, arg3 - 1);
    
    if (arg2 > 0)
        returnString = string_copy(returnString, 1, arg2);
    
    return returnString;
}
