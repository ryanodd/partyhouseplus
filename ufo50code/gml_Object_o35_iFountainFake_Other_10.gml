if (uses > 0)
{
    with (o35_Game)
        scrSfx(soundPoison, 50);
    
    uses--;
    interactName[0] = scrString("env_fountain_bad_prompt");
    o35_Game.isPoisoned = 20;
    scrDrawTextBoxString(camera_get_view_x(view_get_camera(0)) + 64, camera_get_view_y(view_get_camera(0)), 240, -1, -10, "env_fountain_bad_drink");
    
    if (uses <= 0)
        si = 30;
}
else
{
    scrDrawTextBoxString(camera_get_view_x(view_get_camera(0)) + 64, camera_get_view_y(view_get_camera(0)), 240, -1, -10, "env_fountain_dry");
}

used = true;
