if (!active)
    exit;

if (!init)
{
    init = true;
    
    for (var i = 0; i < 3; i++)
    {
        var xx = x + lengthdir_x(64, 120 * i);
        var yy = y + lengthdir_y(64, 120 * i);
        swirl[i] = instance_create(xx, yy, o11_eSwirloB);
    }
}

rot += (0.5 * face);
rot = scrWrap(rot, 360);

for (var i = 0; i < 3; i++)
{
    swirl[i].x = round(x + lengthdir_x(64, (120 * i) + rot));
    swirl[i].y = round(y + lengthdir_y(64, (120 * i) + rot));
}
