var _optioncount = 0;
circlenum = 0;

with (o10_pOption)
{
    _optioncount++;
    
    if (id < other.id)
        other.circlenum += 1;
}

with (o10_pOption)
    circletimeBase = (circlenum / _optioncount) * 360;

image_speed = 0.3;

switch (optionType)
{
    case 0:
        sprite_index = s10_OptionRed;
        
        if (act)
        {
            with (instance_create(x, y, o10_PlayerShot))
            {
                sprite_index = s10_optionBub;
                shotSpeed = 2;
                shotDir = 180 * o10_Player.faceLeft;
                image_angle = shotDir;
                depth = other.depth - 1;
                speed = 0;
                vspd = 0;
                faceLeft = 0;
                damage = 3;
                life = 25;
                shotTurn = 0;
            }
        }
        
        break;
    
    case 1:
        sprite_index = s10_OptionBlue;
        break;
}
