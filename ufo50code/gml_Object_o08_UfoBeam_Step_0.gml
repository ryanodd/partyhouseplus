x += lengthdir_x(8, direction);
y += lengthdir_y(8, direction);

if (t++ == 12)
{
    instance_destroy();
    exit;
}

if (place_meeting(x, y, oEnemy))
{
    var ccount = instance_number(oEnemy);
    var ccollision = array_create(ccount);
    
    for (var i = 0; i < ccount; i++)
        ccollision[i] = instance_find(oEnemy, i);
    
    for (var i = 0; i < ccount; i++)
    {
        if (place_meeting(x, y, ccollision[i]))
        {
            if (ccollision[i].z == 0)
            {
                with (ccollision[i])
                    event_user(EVENT_TAKE_DAMAGE);
                
                scrFX(s08_FxHit, 0.5, xP, yP);
                instance_destroy();
                exit;
            }
        }
    }
}

scr08_perspective();
