event_inherited();
timer++;

if (timer >= 4)
{
    imageAngle += 90;
    
    if (imageAngle == 360)
        imageAngle = 0;
    
    timer = 0;
}

flickerTimer++;

if (y >= room_height)
    instance_destroy();
