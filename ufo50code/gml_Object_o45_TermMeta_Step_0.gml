if (verify(oTextBox))
    exit;

if (activate)
{
    if (room == rm45_CyberOwls)
    {
        var _str = string_line_breaks(scrStringManual("game_meta_message_45_1", 0), 42, 3);
        _h = 64;
        scrDrawTextBoxEx(0, 0, 384, _h, -1000, _str[0], _str[1], _str[2]);
    }
    else
    {
        var _str = string_line_breaks(scrStringManual("game_meta_message_45_2", 0), 42, 3);
        _h = 64;
        scrDrawTextBoxEx(0, 0, 384, _h, -1000, _str[0], _str[1], _str[2]);
    }
    
    activate = false;
}
