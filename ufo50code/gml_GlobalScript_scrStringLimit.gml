function scrStringLimit(arg0, arg1)
{
    var returnString = scrString(arg0);
    
    if (arg1 > 0)
        returnString = string_copy(returnString, 1, arg1);
    
    return returnString;
}
