with (o45__pTop)
{
    if (gui_intro < 100)
        exit;
}

if (other.invincibility == 0 && other.hp > 0 && other.sleepCount == 0 && other.mode > 0 && alarm[0] == 55)
{
    if (stun)
    {
        other.sleepCount = other.sleepCountMax;
        alarm[1] = -1;
    }
    else
    {
        other.hp -= 5;
    }
    
    if (!verify(oTextBox))
    {
        other.direction = point_direction(x, y, other.x, other.y);
        other.speed = 4;
    }
    
    with (other.id)
    {
        invincibility = 10;
        blink = 10;
        alarm[11] = 1;
    }
}
