if (place_meeting(x, y, oBlockPar))
{
    direction += 180;
    
    while (place_meeting(x, y, oBlockPar))
    {
        x += lengthdir_x(1, direction);
        y += lengthdir_y(1, direction);
    }
    
    var fx = scrFX(s38_WhiteBall, 0.5, x, y);
    fx.depth = -50;
    
    for (var i = 0; i < 2; i++)
    {
        var dir = (direction - 30) + (i * 60);
        var bul = instance_create(x, y, o38_Bullet01);
        bul.speed = 0.5;
        bul.direction = dir;
    }
    
    instance_destroy();
}
else if (t++ == 150)
{
    instance_destroy();
}
