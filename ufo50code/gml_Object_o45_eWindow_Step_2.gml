event_inherited();

if (hp < 1 && sprite_index != s45_eWindowDie)
{
    if (worth > 0)
        scr45_GainScore(1, worth * o45__pEngle.combo, x, y - 16);
    
    if (shotsFired == 0)
    {
        instance_create(x, y, o45_pBombRadius);
        instance_create(x, y, o45_ExplosionGen);
    }
    
    obj = instance_create(x, y, o45_eRunnerDie);
    obj.sprite_index = s45_eWindowDie;
    instance_destroy();
}
