event_inherited();

if (!active)
    exit;

if (state == 0)
{
    if (place_meeting(x + sign(xsp), y, oBlockPar))
        xsp *= -1;
    
    if (place_meeting(x, y + sign(ysp), oBlockPar))
        ysp *= -1;
    
    scrMovX(xsp);
    scrMovY(ysp);
    
    if (cooldown-- <= 0)
    {
        if (turn-- <= 0)
        {
            turn = scrChoose(20, 40, 60, 150);
            dirAim += scrChoose(-40, -20, 20, 40);
            
            if ((dirAim % 90) == 0)
                dirAim += scrChoose(-10, 10);
            
            dirAim = scrWrap(dirAim, 360);
            xsp = lengthdir_x(spd, dirAim);
            ysp = lengthdir_y(spd, dirAim);
        }
        
        if (verify(oPlayer))
        {
            if (point_distance(x, y, oPlayer.x, oPlayer.y) < 80)
            {
                dirAim = round(point_direction(x, y, oPlayer.x, oPlayer.y) / 10) * 10;
                
                if ((dirAim % 90) == 0)
                    dirAim += scrChoose(-10, 10);
                
                dirAim = scrWrap(dirAim, 360);
                state = 1;
            }
        }
    }
}
else if (state == 1)
{
    if (t++ == 20)
    {
        with (o38_Mas)
            scrSfx(soundEggerShoot, 50, false, false);
        
        t = 0;
        var _x = round(x + lengthdir_x(6, dirAim));
        var _y = round(y + lengthdir_y(6, dirAim));
        var bul = instance_create(_x, _y, o38_Bullet01);
        bul.speed = 2;
        bul.direction = dirAim;
        var _fx = scrFX(s38_WhiteBall, 0.5, _x, _y);
        _fx.depth = -1;
        cooldown = 120;
        turn = 120;
        xsp = lengthdir_x(spd, dirAim + 180);
        ysp = lengthdir_y(spd, dirAim + 180);
        state = 0;
    }
}
