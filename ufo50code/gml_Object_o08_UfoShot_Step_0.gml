z += 3;
image_index = z / 16;

if (z >= 64)
{
    instance_destroy();
    exit;
}

if (place_meeting(x, y, oEnemy))
{
    var ccount = instance_number(oEnemy);
    var _enemy = array_create(ccount);
    
    for (var i = 0; i < ccount; i++)
        _enemy[i] = instance_find(oEnemy, i);
    
    for (var i = 0; i < ccount; i++)
    {
        if (place_meeting(x, y, _enemy[i]))
        {
            if (abs(z - _enemy[i].z) < 4 && !_enemy[i].nonCollision)
            {
                with (_enemy[i])
                    event_user(EVENT_TAKE_DAMAGE);
                
                scrFX(s08_FxHit, 0.5, xP, yP);
                instance_destroy();
                exit;
            }
        }
    }
}

blink = ++blink % 6;
scr08_perspective();
