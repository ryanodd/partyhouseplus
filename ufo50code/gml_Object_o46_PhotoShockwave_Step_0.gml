if (state == 0)
{
    with (oEnemy)
    {
        if (place_meeting(x, y, other))
        {
            if (invincible == 0)
            {
                muted = true;
                scr46_eDamage(1, other.num);
            }
        }
    }
    
    state = 1;
}
