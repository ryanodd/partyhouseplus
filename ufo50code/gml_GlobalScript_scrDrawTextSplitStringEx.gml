function scrDrawTextSplitStringEx(arg0, arg1)
{
    var strTemp = arg0;
    str[arg1] = "";
    str[arg1 + 1] = "";
    str[arg1 + 2] = "";
    var strlen = string_length(strTemp);
    var strPart = "";
    var maxlen = 42;
    
    if (strlen > (maxlen * 3))
    {
        str[arg1] = string(strlen - (maxlen * 3));
        return strlen - (maxlen * 3);
    }
    
    if (strlen <= maxlen)
    {
        str[arg1] = strTemp;
        return 0;
    }
    
    var m = 0;
    var n = maxlen;
    
    while (m < 3)
    {
        strlen = string_length(strTemp);
        
        if (strlen > maxlen)
        {
            n = maxlen;
            
            while (string_char_at(strTemp, n) != " ")
                n -= 1;
            
            strPart = string_copy(strTemp, 1, n);
            strTemp = string_delete(strTemp, 1, n);
        }
        else
        {
            strPart = strTemp;
        }
        
        if (m == 0)
            str[arg1] = strPart;
        else if (m == 1)
            str[arg1 + 1] = strPart;
        else if (m == 2)
            str[arg1 + 2] = strPart;
        
        if (strlen <= maxlen)
            m = 3;
        else
            m += 1;
    }
    
    return 0;
}
