if (hp < 1)
{
    scrSfx(sfx_explosion01, 80);
    
    if (instance_number(o01_eHeart) == 1)
    {
        muteBGM();
        o01_Game.state = 3;
        o01_Game.substate = 0;
        o01_Game.alarm[1] = 5;
        o01_Game.alarm[2] = 120;
        o01_Game.vx = camera_get_view_x(view_get_camera(0));
        o01_Game.vy = camera_get_view_y(view_get_camera(0));
    }
    
    scrCreateBulletRing(oFX_ExplosionSmall, x - 8, y - 8, 90, 10, 2);
    instance_destroy();
}
