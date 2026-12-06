if (disableMovement)
    exit;

event_inherited();
image_speed = 0;

if (moveTimer < 160)
{
    animationTimer++;
    image_index = floor(animationTimer / 8) % 2;
}

if (moveTimer >= 160 && moveTimer < 200)
    image_index = 2;

if (moveTimer >= 200)
    image_index = 3;
