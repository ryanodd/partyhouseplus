if (scr07_CheckEnemyFreeze(true, false, false))
    exit;

event_inherited();

if ((image_angle % 180) == 0)
    weakSpot = 2;
else
    weakSpot = 5;

image_index += 0.2;

if (image_index < 3)
    image_index += 0.3;

if (image_index >= image_number)
{
    animLoopCount++;
    
    if (animLoopCount < 4)
        image_index = 3;
    else
        animLoopCount = 0;
}

if (state == 0)
{
    if (turning > 1)
    {
        turning -= 1;
        
        if (turning == 1)
        {
            image_angle = (image_angle + 90) % 360;
            image_index = 0;
            animLoopCount = 4;
            
            if ((image_angle % 360) == (movedirDefault % 360) || (image_angle % 360) == ((movedirDefault + 180) % 360))
            {
                turning = 0;
                direction = image_angle + 90;
                speed = 2;
            }
            else
            {
                turning = 10;
            }
        }
    }
    else if (place_meeting(x + lengthdir_x(speed, direction), y + lengthdir_y(speed, direction), obj_floor) || place_meeting(x + lengthdir_x(speed, direction), y + lengthdir_y(speed, direction), obj_jumpthru))
    {
        turning = 10;
        animLoopCount = 4;
        speed = 0;
        image_angle += 90;
        image_index = 0;
    }
}
