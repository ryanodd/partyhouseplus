if (hp > 0)
{
    hp = 0;
    other.hp = 0;
    
    if (other.y < y)
    {
        vspeed = 1;
        other.vspeed = -1;
    }
    else
    {
        vspeed = -1;
        other.vspeed = 1;
    }
}
