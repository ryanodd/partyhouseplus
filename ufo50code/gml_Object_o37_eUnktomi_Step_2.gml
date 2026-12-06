depth = (camera_get_view_y(view_get_camera(0)) + 216) - y - 8;

if (hp < 1 && !instance_exists(oTextBox))
{
    scrWin(global.GARDEN_WIN);
    
    if (!readyToDie)
    {
        speed = 0;
        scrDrawTextBoxSplit(scrString("unktomi"));
        
        with (oTextBox)
            mashProtectionCount = 60;
        
        readyToDie = true;
        o37_Game.tSpider = true;
    }
    else
    {
        instance_create(x - 16, y - 16, oFX_CloudPuff);
        instance_create(x + 16, y - 16, oFX_CloudPuff);
        instance_create(x - 16, y + 16, oFX_CloudPuff);
        instance_create(x + 16, y + 16, oFX_CloudPuff);
        instance_destroy();
    }
}
