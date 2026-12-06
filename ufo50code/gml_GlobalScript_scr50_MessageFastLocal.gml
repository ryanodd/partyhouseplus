function scr50_MessageFastLocal(arg0)
{
    if (controller == 3)
        exit;
    
    var getStr;
    
    if (arg0 != "")
        getStr = scrString(arg0);
    else
        getStr = "";
    
    scrMessageSet(getStr);
    textMessagePos = textMessageLength;
}
