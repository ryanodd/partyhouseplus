event_inherited();

if (hp < 1)
{
    if (worth > 0)
        scr45_GainScore(1, worth * o45__pEngle.combo, x, y - 16);
    
    var obj = instance_create(x, y, o45_eRollerDead);
    obj.sprite_index = sprite_index;
    obj.zVel = 0;
    obj.z = 0;
    instance_destroy();
}
