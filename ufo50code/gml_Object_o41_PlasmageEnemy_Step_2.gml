if (disableMovement)
    exit;

event_inherited();
image_speed = 0;

if (moveTimer < 200)
{
    animationTimer++;
    image_index = floor(animationTimer / 8) % 4;
}

if (moveTimer >= 200 && moveTimer < 260)
    image_index = 1;

if (moveTimer >= 260)
    image_index = 2;
