with (o45__Game)
    scrSfx(soundExplosionSmall, 70, false, false);

with (o45_aCat)
{
    if (abs(x - other.x) < 96)
    {
        if (x > camera_get_view_x(view_get_camera(0)) && x < (camera_get_view_x(view_get_camera(0)) + 384))
        {
            fearful = true;
            hspd = -sign(other.x - x) * 2;
        }
    }
}

var obj = instance_create(x, y, oFX_ExplosionBig);
obj.vspeed = -2;
var _k = 2;

repeat (3)
{
    with (instance_create(x + scrIRandomRange(-16, 16), y + scrIRandomRange(-16, 16), oFX_Delay))
    {
        createAni = 0.5;
        createSpr = sFX_ExplosionBig;
        createSpd = 1;
        createDir = scrIRandomRange(0, 180);
        alarm[0] = _k;
        _k += 2;
    }
}

_k = 0;

repeat (8)
{
    with (instance_create(x, y, oFX_Delay))
    {
        createAni = 0.5;
        createSpr = sFX_ExplosionSmall;
        createSpd = 4;
        createDir = (180 * (_k / 8)) - 45;
        alarm[0] = _k;
        _k = (_k + scrChoose(2, 3, 5)) % 12;
    }
}

if (!hitEnemies)
{
    with (o45__pAsimov)
    {
        if (o45__Game.hp > 0 && point_distance(x, y, other.x, other.y) < 48 && abs(x - other.x) < 32)
        {
            damageFor = 2;
            event_user(15);
            
            if (other.x < x)
                hspd = 2;
            else
                hspd = -2;
        }
    }
}

with (o45_BreakCrate)
{
    if (point_distance(x + 20, y + 16, other.x, other.y) < 32)
    {
        hp = 0;
        instance_destroy();
    }
}
