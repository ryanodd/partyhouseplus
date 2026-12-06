draw_self();

if (state == 1)
{
    var xd = x + lengthdir_x(udist, uang);
    var yd = y + lengthdir_y(udist, uang);
    
    for (var i = 0; i < 3; i++)
    {
        var ti = tt - (10 * i);
        
        if (ti < 1)
            ti += 30;
        
        var ttt = ti / 30;
        var xdd = lerp(xd, x, ttt);
        var ydd = lerp(yd, y, ttt);
        draw_sprite(s38_Beam, 0, xdd, ydd);
    }
}
