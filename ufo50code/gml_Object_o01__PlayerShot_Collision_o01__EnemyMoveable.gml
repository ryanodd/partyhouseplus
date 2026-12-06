if (other.invincibility == 0)
{
    other.hp -= damage;
    
    if (other.hp > 0)
        scrSfx(sfx_damage03, 50);
    
    with (other)
    {
        invincibility = 10;
        blink = 10;
        alarm[11] = 1;
        damaged = true;
    }
}

instance_destroy();
