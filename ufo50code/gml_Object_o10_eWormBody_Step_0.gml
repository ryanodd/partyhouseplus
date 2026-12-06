if (!instance_exists(target))
{
    if (target != -4)
    {
        instance_activate_object(target);
        
        if (instance_exists(target))
        {
            if (target.hp <= 0 || target.invincibility < 0)
                instance_deactivate_object(target);
            
            target = -4;
        }
    }
    
    hp -= 5;
    invincibility = -10;
    var _angle = scrIRandom(360);
    
    if (hp <= 0)
    {
        for (var i = 0; i < 3; i++)
        {
            var fx = instance_create(round(x + lengthdir_x(12, (i * 120) + _angle)), round(y + lengthdir_y(12, (i * 120) + _angle)), oFX_Delay);
            fx.alarm[0] = i * 4;
            fx.createSpr = sFX_WhiteBall;
        }
        
        instance_destroy();
    }
}
else if (target != -4)
{
    if (distance_to_point(target.x, target.y) > 4)
        move_towards_point(target.x, target.y, 1);
    else
        speed = 0;
    
    if (hp < hprev)
    {
        target.hp -= hprev - hp;
        hp = 20;
        target.blink = 10;
    }
    
    image_index = target.image_index - 1;
}

instance_activate_object(tail);

if (blink)
{
    visible = !visible;
    blink--;
}
else
{
    visible = true;
}

hprev = hp;
