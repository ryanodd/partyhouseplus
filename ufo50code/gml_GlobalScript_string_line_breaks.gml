function string_line_breaks(arg0, arg1, arg2)
{
    var currLineNum = 1;
    var currLineContent = "";
    var posAbsolute = 1;
    var posInLine = 1;
    var lastSpaceAbsolute = -1;
    var lastSpaceInLine = -1;
    var lineArray = false;
    global.tooLongWord = false;
    
    if (string_length(arg0) > 2)
        arg0 = string_replace_all(arg0, global.CARRIAGE_RETURN, global.CARRIAGE_RETURN_SIMPLIFIED);
    
    do
    {
        var currChar = string_char_at(arg0, posAbsolute);
        var nextChar;
        
        if (posAbsolute < string_length(arg0))
            nextChar = string_char_at(arg0, posAbsolute + 1);
        else
            nextChar = " ";
        
        var carriageReturn = false;
        
        if (nextChar == global.CARRIAGE_RETURN_SIMPLIFIED)
        {
            nextChar = " ";
            arg0 = string_replace(arg0, global.CARRIAGE_RETURN_SIMPLIFIED, " ");
            carriageReturn = true;
        }
        
        currLineContent += currChar;
        
        if (currChar == " ")
        {
            lastSpaceInLine = posInLine;
            lastSpaceAbsolute = posAbsolute;
        }
        
        if (posInLine == arg1 || carriageReturn)
        {
            if (currChar != " " && nextChar == " ")
            {
                lineArray[currLineNum - 1] = currLineContent;
                posAbsolute++;
            }
            else if (lastSpaceInLine != -1)
            {
                lineArray[currLineNum - 1] = string_copy(currLineContent, 1, lastSpaceInLine - 1);
                posAbsolute = lastSpaceAbsolute;
            }
            else
            {
                lineArray[currLineNum - 1] = currLineContent;
                global.tooLongWord = true;
                posAbsolute++;
            }
            
            currLineContent = "";
            posInLine = 1;
            currLineNum++;
            
            while (string_char_at(arg0, posAbsolute) == " ")
                posAbsolute++;
            
            lastSpaceAbsolute = -1;
            lastSpaceInLine = -1;
        }
        else
        {
            posAbsolute++;
            posInLine++;
        }
    }
    until (posAbsolute > string_length(arg0));
    
    if (currLineContent != "")
        lineArray[currLineNum - 1] = currLineContent;
    
    if (arg2 <= 0)
    {
        return lineArray;
    }
    else
    {
        var fixedArray = false;
        
        for (var l = 0; l < arg2; l++)
        {
            if (l < array_length(lineArray))
                fixedArray[l] = lineArray[l];
            else
                fixedArray[l] = "";
        }
        
        return fixedArray;
    }
}
