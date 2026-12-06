repeat (2)
{
    var xt = x + lengthdir_x(1, dir - (90 * face));
    var yt = y + lengthdir_y(1, dir - (90 * face));
    var xf = x + lengthdir_x(1, dir);
    var yf = y + lengthdir_y(1, dir);
    
    if (!place_meeting(xt, yt, oBlockPar))
        dir = scrWrap(dir - (90 * face), 360);
    else if (place_meeting(xf, yf, oBlockPar))
        dir = scrWrap(dir + (90 * face), 360);
    
    x += lengthdir_x(1, dir);
    y += lengthdir_y(1, dir);
}

var enemy = instance_place(x, y, oEnemy);

if (enemy)
{
    if (enemy.life != -1)
    {
        with (enemy)
            active = true;
        
        if (x < enemy.x)
            enemy.killDir = 1;
        else
            enemy.killDir = -1;
        
        with (enemy)
            scrUFOeDamageB(other.damage, 0);
        
        var fx = scrFX(s38_Flash2, 0.5, x, y);
        fx.depth = -50;
        instance_destroy();
    }
}

if (t++ >= 35)
    instance_destroy();
