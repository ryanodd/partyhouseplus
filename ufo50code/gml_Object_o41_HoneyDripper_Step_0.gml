if (disableMovement)
    exit;

dripTimer++;

if (dripTimer >= 144)
{
    dripTimer = 0;
    image_index = 0;
    visible = false;
    scr41_FireProjectile(o41_HoneyDrop, x, y, 0, 0);
}
else if (dripTimer >= 120)
{
    visible = true;
    image_index = 1;
}
else
{
    visible = false;
}

image_index = 0;
