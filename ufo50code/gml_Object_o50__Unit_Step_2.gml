depth = 500 - y;

if (attackTimer)
{
    attackTimer--;
    image_index = 2;
}
else if ((floor(timer / animFreq) % 2) == 0)
{
    image_index = 0;
}
else
{
    image_index = 1;
}

isFlickering = true;

if (hurtTimer)
    hurtTimer--;

if (hurtArmorTimer)
    hurtArmorTimer--;
