function scrMessageInsertBreaks(arg0)
{
    var lineWidth = arg0;
    var charCount = 0;
    var charHere = "";
    var latestSpace = 1;
    var _msgSplit = string_line_breaks(textMessageFull, arg0 / 8, 0);
    var _msgReassembled = "";
    
    for (var i = 0; i < array_length(_msgSplit); i++)
    {
        _msgReassembled += _msgSplit[i];
        
        if (i != (array_length(_msgSplit) - 1))
            _msgReassembled += global.CARRIAGE_RETURN;
    }
    
    textMessageFull = _msgReassembled;
}
