if (!instance_exists(o45__pAsimov))
    exit;

var _crush = false;

if (!moving && abs((y + (image_yscale * 8)) - o45__pAsimov.y) < o45__Game.screenHeight)
{
    if (up_down == 1)
        _crush = o45__pAsimov.x >= (x - 16) && o45__pAsimov.x <= (x + (image_xscale * 16) + 16) && o45__pAsimov.y > (y + (image_yscale * 16)) && !moving;
    else
        _crush = o45__pAsimov.x >= (x - (image_xscale * 16) - 16) && o45__pAsimov.x <= (x + 16) && o45__pAsimov.y < y && !moving;
}

if (_crush)
{
    moving = 1;
}
else if (moving == 1)
{
    if (move_time-- < 0)
    {
        move_max = max(move_max - 2, 0);
        move_time = move_max;
        
        if (up_down == -1)
            y = max(y + (up_down * 8), to_y);
        else
            y = min(y + (up_down * 8), to_y);
        
        if (y == to_y)
            moving = 2;
        
        var _cancrush = false;
        var _cancrushFoe = -4;
        
        if (o45__Game.hp > 0)
        {
            repeat (16)
            {
                with (instance_place(x, y, o45__pAsimov))
                {
                    if (other.yprevious > y)
                        y--;
                    else
                        y++;
                    
                    _cancrush = true;
                }
                
                with (instance_place(x, y, o45__EnemyMoveable))
                {
                    if (other.yprevious > y)
                        y--;
                    else
                        y++;
                    
                    other.move_max = 20;
                    _cancrushFoe = id;
                }
            }
        }
        
        if (_cancrush && o45__Game.hp > 0)
        {
            with (o45__pAsimov)
            {
                if (place_meeting(x, y, obj_floor))
                {
                    damageFor = 10;
                    event_user(15);
                    x = xprevious;
                    var _k = 0;
                    
                    repeat (4)
                    {
                        with (instance_create(x + scrRandomRange(-8, 8), y + scrRandomRange(-8, 8), oFX_Delay))
                        {
                            createAni = 0.5;
                            createSpr = sFX_ExplosionBig;
                            createSpd = 2;
                            createDir = scrIRandomRange(0, 350);
                            alarm[0] = _k;
                            _k = (_k + scrChoose(2, 3, 5)) % 12;
                        }
                    }
                    
                    visible = 0;
                }
            }
        }
        
        if (_cancrushFoe != -4)
        {
            with (_cancrushFoe)
            {
                if (place_meeting(x, y, obj_floor))
                {
                    with (o45__Game)
                        scrSfx(soundExplosionSmall, 70, false, false);
                    
                    worth = 0;
                    hp = 0;
                    stunned = true;
                    image_index = 0;
                    var _k = 0;
                    
                    repeat (4)
                    {
                        with (instance_create(x + scrRandomRange(-8, 8), y + scrRandomRange(-8, 8), oFX_Delay))
                        {
                            createAni = 0.5;
                            createSpr = sFX_ExplosionBig;
                            createSpd = 2;
                            createDir = scrIRandomRange(0, 350);
                            alarm[0] = _k;
                            _k = (_k + scrChoose(2, 3, 5)) % 12;
                        }
                    }
                }
            }
        }
    }
}
