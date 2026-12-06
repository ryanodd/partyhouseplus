function scr41_DrawThrowBag()
{
    var returnVal = ds_list_find_value(throwBag, throwIndex);
    throwIndex++;
    
    if (throwIndex > 2)
    {
        throwIndex = 0;
        scr41_PrepThrowBag(global.mmThrowPower);
    }
    
    return returnVal;
}
