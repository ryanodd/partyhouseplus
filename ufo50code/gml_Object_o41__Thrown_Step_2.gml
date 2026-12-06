event_inherited();
timer++;
trailTimer++;

if (wingTimer > 0)
{
    image_speed = 0;
    image_index = 1;
}
else if (category == CAT_CREATURE && flying)
{
    image_speed = 0;
    image_index = image;
}
else if (category == CAT_CREATURE && wingTimer == 0)
{
    image_speed = 0.3;
}
else if (image_number > 1 && rollSpeed != 0)
{
    image_speed = rollSpeed / 5;
}
else if (type == o41_Axe)
{
    image_speed = 0.2;
}
else
{
    image_speed = 0;
}
