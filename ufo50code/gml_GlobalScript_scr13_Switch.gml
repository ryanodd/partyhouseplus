function scr13_Switch()
{
    with (o13_CapturedBrand)
    {
        var newRobber = instance_create(x, y, o13_Robber);
        
        with (newRobber)
        {
            controller = 1;
            faceDirection = RIGHT;
            mode = STOP;
            sprite_index = s13_Brand;
            disableMovement = true;
            onWatch = false;
            hasGun = false;
        }
        
        with (o13_Game)
            ds_list_add(teamList[1], newRobber);
        
        instance_destroy();
    }
    
    with (o13_Gear)
        opening = true;
    
    with (o13_GearBG)
        closing = true;
    
    objImage = !objImage;
    
    if (type != OBJ_CHARACTER)
        image_index = objImage;
    
    with (o13_Game)
        hitSwitch = true;
}
