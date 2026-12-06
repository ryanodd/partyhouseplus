event_inherited();

if (hp < 1 && sprite_index != s45_eWNadeDie)
{
    if (worth > 0)
        scr45_GainScore(1, worth * o45__pEngle.combo, x, y - 16);
    
    obj = instance_create(x, y, o45_eRunnerDie);
    obj.sprite_index = s45_eWindowDie;
    instance_destroy();
}
