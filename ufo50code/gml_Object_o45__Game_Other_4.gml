if (!verify(oGame))
    scrInitRoom();

if (room == rm45_CyberOwls)
{
    set_view(384, 224);
    scrDeactivateOutsideView(0, 0);
    
    with (o45_mapWells)
        visible = true;
    
    with (o45_mapAsimoff)
        visible = true;
    
    with (o45_mapEngle)
        visible = true;
    
    with (o45_mapGuin)
        visible = true;
    
    with (o45_mapHuxley)
        visible = true;
}
else if (room == rm45_CyberOwls2)
{
    set_view(1920, 672);
    scrDeactivateOutsideView(0, 0);
    scrActivateRegion(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), 384, 224, true);
    currLevel = 0;
    state = 3;
    currWorld = 3;
    substate = 0;
    currArea = 0;
    areaX = 1920;
    areaY = 672;
    areaWidth = screenWidth;
    areaHeight = screenHeight;
    tranqs = 3;
    bullets = 3;
    grenades = 0;
    stunNades = 0;
    cardRed = 0;
    cardGreen = 0;
    cardBlue = 0;
    mp_grid_destroy(pathGrid);
    pathGrid = mp_grid_create(areaX, areaY, areaWidth div 16, areaHeight div 16, 16, 16);
    instance_activate_object(o45_WallTopCrack);
    mp_grid_add_instances(pathGrid, obj_floor, false);
    mp_grid_add_instances(pathGrid, o45_WallTopCrack, false);
    
    if (sneakList != -1)
        ds_list_destroy(sneakList);
    
    sneakList = ds_list_create();
    spotted = 0;
    
    if (instance_exists(o45__pTop))
    {
        with (o45__pTop)
            skipFrameCount = 10;
    }
}
