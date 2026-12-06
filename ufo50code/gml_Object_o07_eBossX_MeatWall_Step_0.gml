if (o07__Game.state == -99)
    exit;

if (!active)
    exit;

moveTimer++;
var _isHad = false;
var _exists = false;

with (o07_eBossX_Phase1)
{
    if (state != -1)
        _exists = true;
}

with (o07_eBossX_Phase2)
{
    if (instance_exists(oTextBox))
        exit;
    
    _exists = true;
    other.wriggleTime += 10;
    other.wriggleAmt = min(other.wriggleAmt + 0.1, 1);
}

with (o07_eBossX_Phase3)
{
    if (instance_exists(oTextBox))
        exit;
    
    _exists = true;
    other.wriggleTime += 10;
    other.wriggleAmt = min(other.wriggleAmt + 0.1, 1);
}

if (!_exists)
{
    instance_deactivate_object(id);
    exit;
}

with (o07_Player)
{
    if (!verify(o07__Game) || o07__Game.hp <= 0)
    {
        scr07_BossXRoom().stop();
        break;
    }
    
    if ((place_meeting(x - 8, y, other.id) || place_meeting(x + 8, y, other.id)) || (other.leftWall && x < (other.x + 32)) || (!other.leftWall && x > other.x))
    {
        if (invincibility == 0)
        {
            invincibility = 60;
            blink = 60;
            alarm[11] = 1;
            
            if (o07__Game.modSlot[0] == 2)
                o07__Game.hp -= floor(other.damage / 2);
            else
                o07__Game.hp -= other.damage;
        }
        
        if (o07__Game.hp <= 0)
        {
            sprite_index = s07_pDead;
            instance_create(x, y, o07_pDeadElec);
            dead = true;
            invincibility = 999;
            blink = 999;
            alarm[11] = 1;
            alarm[10] = 50;
            hspd = -sign(x - (other.x + (other.image_xscale * 8)));
        }
        
        repeat (24)
        {
            if (!place_meeting(x, y, other.id))
                break;
            
            x -= sign(x - (o07__Game.areaX + (o07__Game.areaWidth * 0.5)));
        }
    }
}
