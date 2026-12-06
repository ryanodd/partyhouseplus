with (o45_eHackoon)
{
    if (hp <= 0)
        exit;
}

with (o45_eHawk)
{
    if (hp <= 0)
        exit;
}

if (invincibility == 0 && o45__Game.hp > 0 && !instance_exists(oTextBox))
{
    o45__Game.hp--;
    invincibility = 24;
    blink = 12;
    alarm[10] = 1;
    alarm[11] = 1;
    moveCount = 120;
    stunCount = 12;
    
    if (o45__Game.hp <= 0)
    {
        with (o45__Game)
            scrSfx(soundGuinDie, 80, false, false);
        
        direction = point_direction(other.x, other.y, x, y);
        xVel = 0;
        yVel = 0;
        speed = 4;
    }
    else
    {
        with (o45__Game)
            scrSfx(soundPlayerDamage, 50);
    }
}

if (other.explodeOnContact && !instance_exists(oTextBox))
{
    o45__Game.hp--;
    
    with (other.id)
        event_user(0);
}
