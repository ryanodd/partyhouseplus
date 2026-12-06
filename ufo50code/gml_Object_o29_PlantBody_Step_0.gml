var _xv = camera_get_view_x(view_get_camera(0));

if (x <= (_xv - 32) || x >= (_xv + 384 + 32))
    onScreen = false;
else
    onScreen = true;

visible = onScreen;

if (!onScreen)
    exit;

var numPlants = 0;

with (o29_Plant)
{
    if (onScreen)
        numPlants++;
}

if (growCounter)
{
    growCounter--;
    
    if (growCounter == 1)
    {
        if (!collision_rectangle(x, y - 16, x + 15, y - 1, oJPlat___Wall, false, false) && !collision_rectangle(x, y - 16, x + 15, y - 1, o29_SpikesLeft, false, false) && !collision_rectangle(x, y - 16, x + 15, y - 1, o29_SpikesRight, false, false) && y >= (o29_Game.topY + 16))
        {
            var plant = instance_create(x, y - 16, o29_PlantBody);
            
            with (plant)
                growCounter = 5;
        }
        else if (numPlants < 8)
        {
            if (collision_rectangle(x, y - 16, x + 15, y - 1, oJPlat___Wall, false, false) || collision_rectangle(x, y - 16, x + 15, y - 1, o29_SpikesLeft, false, false) || collision_rectangle(x, y - 16, x + 15, y - 1, o29_SpikesRight, false, false) || y < (o29_Game.topY + 16))
            {
                var plant = instance_create(x, y, o29_Plant);
                instance_destroy();
            }
        }
    }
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
    
    if (plantBelow != -4)
        plantBelow.onFire = true;
    
    var plantAbove = instance_place(x, y - 16, o29_PlantBody);
    
    if (plantAbove != -4)
        plantAbove.onFire = true;
}
