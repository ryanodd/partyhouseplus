if (!instance_exists(o34_Mas))
    exit;

if (!init)
{
    if (o34_Mas.multip && (o34_Mas.life[0] < 0 || o34_Mas.life[1] < 0))
    {
        mode = 1;
        sprite_index = s34_BalloonB;
    }
    
    init = true;
}

if (pop)
{
    scrFX(s34_EffectHit, 0.5, x, y);
    var p = instance_create(x, y, o34_Points);
    
    if (mode == 0)
    {
        p.image_index = 4;
        o34_Mas.life[snum]++;
    }
    else if (mode == 1)
    {
        p.image_index = 5;
        var _x = round(camera_get_view_x(view_get_camera(0)) + 192);
        var _y = camera_get_view_y(view_get_camera(0)) - 48;
        var ghost = instance_create(_x, _y, o34_Ghost);
        
        if (snum == 0)
        {
            o34_Mas.life[1] = 0;
            ghost.num = 1;
            ghost.myWpn = o34_Shuriken;
            ghost.sprite_index = s34_P2Ghost;
        }
        else
        {
            o34_Mas.life[0] = 0;
            ghost.num = 0;
            ghost.myWpn = o34_Shuriken2;
            ghost.sprite_index = s34_NinjaGhost;
        }
        
        with (o34_Balloon)
        {
            mode = 0;
            sprite_index = s34_BalloonA;
        }
    }
    
    instance_destroy();
    exit;
}

if (t++ == 20)
{
    t = 0;
    
    if (image_index < 3)
    {
        image_index++;
    }
    else
    {
        image_index = 0;
        cycle++;
    }
}

sine += 2;
sine = scrWrap(sine, 360);
x -= dsin(sine);

if (o34_Mas.scroll && global.halfTime == 0)
    x++;

y -= (1/3);

if (y < (camera_get_view_y(view_get_camera(0)) - 16))
{
    if (instance_number(o34_Balloon) <= 1)
        mute(sfx_special_loop00);
    
    instance_destroy();
}
