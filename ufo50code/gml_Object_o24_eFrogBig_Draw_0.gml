if (state == 50)
{
    if (t < 45)
        draw_sprite(s24_eFrogBigPeek, 0, x, y);
    
    exit;
}
else if (state == 21)
{
    for (var i = 7; i > 0; i--)
        draw_sprite(s24_eFrogBigTongue, 1, txp[i], typ[i]);
}

event_inherited();
