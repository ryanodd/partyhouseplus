if (scr07_CheckDrawOkay())
    exit;

if ((frameTime % 2) == 0)
    exit;

if (instance_exists(o07__Enemy))
{
    var i = (x - 48) + (frameTime % 48);
    
    while (i < (x + (16 * (image_xscale + 1))))
    {
        draw_sprite(s07_LoopWarning, frameTime / 2, i, y);
        draw_sprite(s07_LoopWarning, frameTime / 2, i, y + o07__Game.screenHeightEx);
        i += 48;
    }
}
else
{
    var i = (x - 48) + (frameTime % 48);
    
    while (i < (x + (16 * (image_xscale + 1))))
    {
        draw_sprite(s07_LoopOkay, frameTime / 4, i, y);
        draw_sprite(s07_LoopOkay, frameTime / 4, i, y + o07__Game.screenHeightEx);
        i += 48;
    }
}
