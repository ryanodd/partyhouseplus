event_inherited();
timer++;

if (timer % 4)
    image_angle += 90;

if (onGround)
{
    if (scr29_GrowPlant(false))
    {
        scr29_Explode(s29_PlantPart);
        instance_destroy();
        exit;
    }
}

scr29_Swim();

if (!scrOnScreenEx(0))
    instance_destroy();
