function scr47DrawShadow(arg0, arg1)
{
    var _obj = arg0;
    var _siz = arg1;
    
    with (_obj)
    {
        if (_siz == 0)
        {
            if (y > 104)
                draw_sprite(s47_Shadow, 0, x, 172);
        }
        else if (y > 72)
        {
            if (y > 104)
                draw_sprite(s47_Shadow, 1, x, 172);
            else
                draw_sprite(s47_Shadow, 0, x, 172);
        }
    }
}
