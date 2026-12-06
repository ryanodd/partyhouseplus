function scr07_DrawDeathUI(arg0, arg1)
{
    var _string1 = "";
    var _string2 = "";
    scrSetFont(global.fontTallBG);
    draw_set_color(c_white);
    
    if (cloneCount > 0)
    {
        _string1 = scrString("dead_clone");
        
        if (cloneCount > 1)
            _string2 = scrStringVal("dead_clone_several", cloneCount);
        else if (cloneCount == 1)
            _string2 = scrStringVal("dead_clone_single", cloneCount);
        else
            _string2 = scrStringVal("dead_clone_final", cloneCount);
    }
    else
    {
        _string1 = scrString("dead_game_over");
    }
    
    scrDrawTextCentered(_string1, arg0, (arg1 + 108) - 8, 8, 384);
    scrDrawTextCentered(_string2, arg0, arg1 + 108 + 16, 8, 384);
    scrSetFont(global.fontTerminal);
}
