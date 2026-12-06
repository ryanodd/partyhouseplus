if (hp < 1)
{
    with (o07__Game)
        scrSfx(soundEnemyDie, 50, false, false);
    
    if (enemySize == 0)
    {
        instance_create(x, y, oFX_ExplosionSmall);
        
        with (instance_create(x, y, o07_ExplosionGen))
        {
            explosionNum = 3;
            explosionRadius = 8;
        }
        
        scrCreateBullet(oFX_ExplosionSmall, x, y, rand(1, 360), -1, -1, 3);
    }
    else
    {
        instance_create(x, y, oFX_ExplosionBig);
        instance_create(x, y, o07_ExplosionGen);
        scrCreateBullet(oFX_ExplosionSmall, x, y, rand(1, 360), -1, -1, 3);
    }
    
    instance_destroy();
    exit;
}

if (image_yscale == -1)
    on_ground = vspd <= 0 && (place_meeting(x, y - 1, obj_floor) || place_meeting(x, y - 1, obj_jumpthru));
else
    on_ground = vspd >= 0 && (place_meeting(x, y + 1, obj_floor) || place_meeting(x, y + 1, obj_jumpthru));

h_counter += hspd;
v_counter += vspd;
var h = round(h_counter);
var v = round(v_counter);
h_counter -= h;
v_counter -= v;
var collide = false;
var slope = false;

repeat (abs(h))
{
    if (place_meeting(x + sign(h), y, obj_floor))
    {
        collide = true;
        break;
    }
    else
    {
        x += sign(h);
    }
}

if (collide)
    event_perform(ev_other, ev_user0);

if (slope)
    hspd = approach(hspd, 0, S_SLOPE_SLOW);

collide = false;

repeat (abs(v))
{
    if (place_meeting(x, y + sign(v), obj_floor) || (place_meeting(x, y + sign(v), obj_jumpthru) && !place_meeting(x, y, obj_jumpthru)))
    {
        collide = true;
        break;
    }
    else
    {
        y += sign(v);
    }
}

if (collide)
    event_perform(ev_other, ev_user1);
