if (o22_Game.state == o22_Game.STATE_VICTORY || o22_Game.state == o22_Game.STATE_MATCH_OVER)
    exit;

if (other.state != other.STATE_RESET && canHit)
{
    scrSfx(sfx_damage01, 70);
    
    if (other.id != owner)
    {
        canHit = false;
        
        with (other.id)
        {
            scr22_SwitchState(STATE_STUNNED);
            stunCount = 64;
            z = 1;
            zVel = 5;
            xVel = 2 * other.image_xscale;
            chargeCount = 0;
            ammo = max(ammo - 1, 0);
        }
        
        retracting = true;
        
        if (instance_exists(owner))
            direction = point_direction(x, y, owner.x, owner.y);
    }
}
