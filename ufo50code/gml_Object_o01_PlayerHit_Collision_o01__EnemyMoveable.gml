if (other.invincibility == 0)
{
    with (other)
    {
        hp -= 2;
        
        if (hp > 0)
            scrSfx(sfx_damage03, 50);
        
        invincibility = 10;
        blink = 10;
        alarm[11] = 1;
        damaged = true;
    }
}
