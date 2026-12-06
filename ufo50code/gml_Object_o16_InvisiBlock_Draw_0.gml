if (instance_exists(oPlayer))
{
    var xd = abs(oPlayer.x - x);
    var yd = abs(oPlayer.y - y);
    
    if (t > 0 || (xd <= 32 && yd <= 32))
        draw_self();
}
