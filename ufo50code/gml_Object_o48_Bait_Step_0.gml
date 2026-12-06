if (disabled)
    exit;

event_inherited();

if (timer > 0)
    isFlickering = true;

if (timer >= 480)
    instance_destroy();

var nearMonster = instance_place(x, y, o48__Enemy);

if (!verify(nearMonster))
    isFlickering = false;

if (instance_place(x, y, o48_Hazard) && !steamed)
    steamed = true;

if (steamed)
{
    flyTimer++;
    
    if (flyTimer == 300 && instance_number(o48_Fly) == 0)
    {
        var loops = 0;
        var randX, randY, xGen, yGen;
        
        do
        {
            randX = scrIRandomRange(0, 8);
            randY = scrIRandomRange(0, 5);
            xGen = 16 + (randX * 32) + camera_get_view_x(view_get_camera(0));
            yGen = 8 + (randY * 32) + camera_get_view_y(view_get_camera(0));
            loops++;
            
            if (loops >= 200)
                exit;
        }
        until ((randX == 0 || randX == 8 || randY == 0 || randY == 5) && !collision_rectangle(xGen, yGen, xGen + 31, yGen + 31, oJTopDown_Wall, false, true) && !collision_rectangle(xGen, yGen, xGen + 31, yGen + 31, o48__Enemy, false, true) && !collision_rectangle(xGen, yGen, xGen + 31, yGen + 31, o48_Spaceman, false, true));
        
        instance_create(xGen + 16, yGen + 16, o48_Fly);
        
        with (o48_Game)
            scrSfx(soundFlyArrive, 60);
    }
}
