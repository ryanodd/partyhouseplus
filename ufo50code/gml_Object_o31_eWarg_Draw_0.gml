if (step < 4)
{
    var i = 4 - step;
    
    while (i > 0)
    {
        var ii = (i + 1) * 2;
        draw_sprite(s31_eBombo, 0, xo[ii], yo[ii]);
        i--;
    }
}

event_inherited();

if (state == 2)
{
    if ((t % 3) < 2)
        draw_sprite(s31_eBullet5Charge, 0, xc, yc);
}
