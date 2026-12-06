if (other.invincibility == 0)
{
    other.hp -= damage;
    
    with (other)
    {
        if (object_index == o15_Cavian)
            damagedCount = 10;
        
        if (hp <= 0)
        {
            if (object_index == o15_Cavian)
            {
                if (!deathSound)
                {
                    scrSfx(sfx_bird00, 79);
                    deathSound = true;
                }
            }
            else
            {
                scrSfx(sfx_die02, 70);
            }
        }
        
        invincibility = 10;
        blink = 10;
    }
}

instance_destroy();
