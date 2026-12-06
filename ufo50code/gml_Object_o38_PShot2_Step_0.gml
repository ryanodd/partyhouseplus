if (speed > 2)
    speed = max(2, speed * 0.85);

var enemy = instance_place(x, y, oEnemy);
var chest = instance_place(x, y, o38_Chest);

if (enemy)
{
    with (enemy)
        active = true;
    
    if (x < enemy.x)
        enemy.killDir = 1;
    else
        enemy.killDir = -1;
    
    with (enemy)
        scrUFOeDamageB(other.damage, 0);
    
    if (instance_exists(enemy))
    {
        if (!enemy.immobile)
        {
            with (enemy)
            {
                repeat (3)
                {
                    var xkb = lengthdir_x(2, other.pushdir);
                    var ykb = lengthdir_y(2, other.pushdir);
                    
                    if (!place_meeting(x + xkb, y + ykb, oBlockPar))
                    {
                        x += xkb;
                        y += ykb;
                    }
                }
                
                xx = x;
                yy = y;
            }
        }
    }
    
    var fx = scrFX(s38_Flash2, 0.5, x, y);
    fx.depth = -50;
    instance_destroy();
}
else if (chest)
{
    if (chest.state == 0)
    {
        with (chest)
        {
            life -= other.damage;
            dflash = true;
            
            if (life <= 0)
            {
                with (o38_Mas)
                    scrSfx(soundChestOpen, 60);
                
                image_index = 1;
                state = 1;
            }
        }
        
        var fx = scrFX(s38_Flash2, 0.5, x, y);
        fx.depth = -50;
        instance_destroy();
    }
}
else if (t++ == 12)
{
    instance_destroy();
}
