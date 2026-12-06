function scr12_SetTextBoxYesNo(arg0, arg1)
{
    activate = false;
    yesNoWaiting = true;
    
    if (instance_exists(oTextBox))
    {
        var _soundNavi = -1;
        
        with (o12__Game)
            _soundNavi = soundMenuNavi;
        
        with (oTextBox)
        {
            soundNavi = _soundNavi;
            yesNo = true;
            height = 48;
            yesNoPosX = (x + width) - 8;
            yesNoPosY = y + height + 16;
            callerID = arg0;
            
            if (arg1)
            {
                currStr = 4;
                opened = true;
            }
        }
        
        return true;
    }
    
    return false;
}
