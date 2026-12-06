if (uses > 0)
{
    uses--;
    interactName[0] = scrString("env_fountain_good_prompt");
    
    with (o35_Game)
    {
        scrSfx(soundHeal, 50);
        hp = hpMax;
        isPoisoned = 0;
        isStone = 0;
        isBurning = 0;
    }
    
    scrDrawTextBoxString(camera_get_view_x(view_get_camera(0)) + 64, camera_get_view_y(view_get_camera(0)), 240, -1, -10, "env_fountain_good_drink");
    
    if (uses <= 0)
        si = 30;
}
else
{
    scrDrawTextBoxString(camera_get_view_x(view_get_camera(0)) + 64, camera_get_view_y(view_get_camera(0)), 240, -1, -10, "env_fountain_dry");
}

used = true;
