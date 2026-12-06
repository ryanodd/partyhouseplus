if (shotSpeed <= 0 || other.invincibility < 0)
    exit;

if (other.invincibility == 0)
{
    var _vuln = other.sprite_index == s10_MorayTail;
    
    if (other.hp > 10)
        other.hp = max(other.hp - damage, 10);
    else
        scrCreateBulletRing(o10__EnemyShot, other.x, other.y, point_direction(other.x, other.y, xstart, ystart), 5, 2);
    
    other.blink = 12;
    other.invincibility = 10;
    
    with (o10_eMorayHead)
    {
        if (_vuln)
            hp -= ceil(other.damage / 3);
        else
            hp -= 1;
        
        blink = 10;
        alarm[11] = 1;
    }
}

event_user(0);
