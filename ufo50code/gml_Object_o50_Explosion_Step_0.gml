var enemyTeam;

if (team == 1)
    enemyTeam = 2;
else
    enemyTeam = 1;

with (o50__Unit)
{
    if (collision_rectangle(bbox_left, bbox_top + flightY, bbox_right, bbox_bottom + flightY, other.id, 0, 0))
    {
        if (height == other.targetHeight && !hurtTimer && !hurtArmorTimer && team == enemyTeam)
        {
            if (armor > 0 && attackTimer == 0)
            {
                armor -= other.damage;
                scrFlickerInit(id);
                hurtArmorTimer = 24;
                
                with (o50_Game)
                    stalemateTimer = 0;
                
                with (o50_Game)
                    surpriseAttack = false;
            }
            else
            {
                hp -= other.damage;
                scrFlickerInit(id);
                hurtTimer = 24;
                
                with (o50_Game)
                    stalemateTimer = 0;
                
                with (o50_Game)
                    surpriseAttack = false;
            }
        }
    }
}

with (o50_Building)
{
    if (collision_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom, other.id, 0, 0))
    {
        if (!hurtTimer)
        {
            hp -= other.damage;
            scrFlickerInit(id);
            hurtTimer = 24;
            
            with (o50_Game)
                stalemateTimer = 0;
            
            with (o50_Game)
                surpriseAttack = false;
        }
    }
}
