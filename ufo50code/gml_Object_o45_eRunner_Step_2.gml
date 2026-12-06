event_inherited();

if (hp < 1)
{
    if (worth > 0)
        scr45_GainScore(1, worth * o45__pEngle.combo, x, y - 16);
    
    instance_create(x, y, o45_eRunnerDie);
    instance_destroy();
}
