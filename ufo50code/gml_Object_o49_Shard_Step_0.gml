image_speed = 0;
image_index = myColor;

if (speed > 0)
    speed -= 0.2;

timer++;

if (timer >= 20)
    instance_destroy();
