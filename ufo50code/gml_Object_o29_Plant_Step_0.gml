var _xv = camera_get_view_x(view_get_camera(0));

if (x <= (_xv - 32) || x >= (_xv + 384 + 32))
    onScreen = false;
else
    onScreen = true;

visible = onScreen;

if (!onScreen)
    exit;

if (instance_place(x, y, o29_WaterBody))
    timer = 0;

timer++;

if (timer == 150)
    image_index = 1;

if (timer == 170)
{
    if (!instance_place(x - 16, y, oJPlat___Wall))
    {
        var spore = instance_create(x + 8, y + 8, o29_Spore);
        
        if (instance_exists(spore))
        {
            spore.deltaY = -4;
            spore.deltaX = -1.5;
            spore.depth = 40;
        }
    }
    
    if (!instance_place(x + 16, y, oJPlat___Wall))
    {
        var spore = instance_create(x + 8, y + 8, o29_Spore);
        
        if (instance_exists(spore))
        {
            spore.deltaY = -4;
            spore.deltaX = 1.5;
            spore.depth = 40;
        }
    }
}

if (timer == 190)
{
    image_index = 0;
    timer = 0;
}

if (instance_place(x, y, o29__ExplosionBig))
    onFire = true;

if (scr29_Burn(60))
{
    scr29_Explode(s29_PlantPart);
    instance_destroy();
    exit;
}

if (onFire && burnCounter >= 50)
{
    var plantBelow = instance_place(x, y + 16, o29_PlantBody);
    
    if (instance_exists(plantBelow))
        plantBelow.onFire = true;
    
    var plantAbove = instance_place(x, y - 16, o29_PlantBody);
    
    if (instance_exists(plantAbove))
        plantAbove.onFire = true;
}
