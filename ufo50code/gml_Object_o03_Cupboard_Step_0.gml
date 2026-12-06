if (!init)
{
    if (!place_meeting(x - 8, y, oBlockPar))
    {
        face = -1;
        image_xscale = face;
        x += 16;
    }
    
    init = true;
}

if (!verify(oPlayer))
    exit;

if (state == 0)
{
    if (point_distance(x, y, oPlayer.x, oPlayer.y) < 64)
    {
        if ((face == 1 && (x + 16) < oPlayer.x) || (face == -1 && (x - 16) > oPlayer.x))
        {
            with (o03_Mas)
                scrSfx(soundCupboardShot, 60, false, false);
            
            if (face == 1)
            {
                var myPlate = instance_create(x + 16 + 8, y + 8, o03_Plate);
                myPlate.direction = 45;
            }
            else
            {
                var myPlate = instance_create(x - 16 - 8, y + 8, o03_Plate);
                myPlate.direction = 135;
            }
            
            image_index = 1;
            state = 1;
        }
    }
}
