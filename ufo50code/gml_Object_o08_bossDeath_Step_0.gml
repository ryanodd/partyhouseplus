scr08_perspective();
f = ++f % 8;

if ((++t % 12) == 0)
{
    var _x = x + scrIRandomRange(-80, 80);
    var _y = y + scrIRandomRange(-80, 80);
    var fx = instance_create(_x, _y, o08_Explosion);
    
    with (fx)
    {
        sprite_index = sFX_ExplosionBig;
        image_speed = 1/3;
        z = other.z;
        scr08_perspective();
        depth--;
    }
    
    if (++c == 12)
    {
        with (o08_Mas)
        {
            if (state == GAMESTATE_BOSS_ACTIVE)
                state = GAMESTATE_BOSS_POST;
        }
        
        instance_destroy();
    }
}
