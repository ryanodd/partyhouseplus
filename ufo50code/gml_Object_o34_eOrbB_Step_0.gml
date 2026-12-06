if (place_meeting(x, y + 1, oCliff))
    x += xSpeed;
else
    y += 4;

if (y > 224)
    instance_destroy();
