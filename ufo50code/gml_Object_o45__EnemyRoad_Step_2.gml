event_inherited();

if (state != -99 && hp <= 0)
{
    if (big)
    {
        var obj = instance_create(x, y, o45_ExplosionGen);
        obj.owner = id;
        alarm[10] = 120;
    }
    
    alarm[11] = 8;
    invincibility = 9999;
    blink = 9999;
    state = -99;
    exit;
}
