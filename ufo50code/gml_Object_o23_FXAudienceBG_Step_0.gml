if (alarm[0] < 20 && alarm[0] > -1)
{
    image_speed = 0;
    image_index = lerp(1, 3, alarm[0] / 20);
}
