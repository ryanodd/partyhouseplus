for (var i = 0; i < 3; i++)
{
    if ((t % 5) < 4)
    {
        var ii = (i + 1) * 3;
        draw_sprite(s31_eBullet5, i + 1, xt[ii], yt[ii]);
    }
}

draw_self();
