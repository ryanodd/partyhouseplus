if (disableMovement)
    exit;

event_inherited();

if (timer < 24)
{
    image_index = 0;
    image_speed = 0;
}
else if (timer >= 24 && timer < 60)
{
    image_index = 2;
    image_speed = 0;
}
else if (timer >= 60 && timer < 76)
{
    image_index = 3;
    image_speed = 0;
}
else if (timer >= 76 && timer < 92)
{
    image_index = 4;
    image_speed = 0;
}
else if (timer >= 92 && timer < 120)
{
    image_index = 0;
    image_speed = 0;
}
else if (timer >= 120)
{
    image_speed = 0;
    image_index = floor(timer / 8) % 2;
}
