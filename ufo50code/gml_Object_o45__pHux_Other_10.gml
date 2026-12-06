with (o45_eNuke)
{
    if (hp <= 0)
        exit;
}

with (o45_eToad)
{
    if (hp <= 0)
        exit;
}

if (hp <= 0)
    exit;

hp -= 1;
stunned = true;
invincible = true;
blinkCount = 20;
alarm[2] = 10;
alarm[3] = 5;
xVel = -1;
yVel = sign(y - other.y) * 2;

if (hp > 0)
{
    with (o45__Game)
        scrSfx(soundPlayerDamage, 50);
}
else
{
    with (o45__Game)
        scrSfx(soundHuxleyDie, 80, false, false);
}
