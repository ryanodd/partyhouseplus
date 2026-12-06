with (other)
{
    if (o45__Game.hp > 0 && invincibility == 0 && !instance_exists(oTextBox))
    {
        o45__Game.hp = max(o45__Game.hp - 2, 0);
        combo = 0;
        comboCount = 0;
        invincibility = 50;
        blink = 50;
        alarm[11] = 1;
    }
}
