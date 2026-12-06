if (disableAll)
    exit;

event_inherited();
timer++;
var otherWeapon = collision_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom, o42__Weapon, 0, 1);

if (verify(otherWeapon) && !deflected)
{
    if (!otherWeapon.deflected)
    {
        if (DEFLECT_SAME || fightID != otherWeapon.fightID)
        {
            scrSfx(o42_Game.soundWeaponClash, 60);
            scr42_FX(s42_Deflect, 0.5, round((x + otherWeapon.x) / 2), round((y + otherWeapon.y) / 2));
            
            if (deflectPriority == otherWeapon.deflectPriority)
            {
                deflected = true;
                justDeflected = true;
                otherWeapon.deflected = true;
                otherWeapon.justDeflected = true;
                
                with (o42__Weapon)
                {
                    if (object_index == other.object_index && fightID == other.fightID && !deflected)
                    {
                        deflected = true;
                        justDeflected = true;
                    }
                    
                    if (object_index == otherWeapon.object_index && fightID == otherWeapon.fightID && !deflected)
                    {
                        deflected = true;
                        justDeflected = true;
                    }
                }
            }
            else if (deflectPriority < otherWeapon.deflectPriority)
            {
                deflected = true;
                justDeflected = true;
                
                with (o42__Weapon)
                {
                    if (object_index == other.object_index && fightID == other.fightID && !deflected)
                    {
                        deflected = true;
                        justDeflected = true;
                    }
                }
            }
            else
            {
                otherWeapon.deflected = true;
                otherWeapon.justDeflected = true;
                
                with (o42__Weapon)
                {
                    if (object_index == otherWeapon.object_index && fightID == otherWeapon.fightID && !deflected)
                    {
                        deflected = true;
                        justDeflected = true;
                    }
                }
            }
            
            with (o42_Game)
            {
                if (o42_Game.HIT_PAUSE && !freezeFrame)
                    scr42_FreezeFrame(6);
            }
        }
    }
}
