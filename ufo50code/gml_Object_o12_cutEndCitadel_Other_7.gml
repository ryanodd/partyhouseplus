if (sprite_index == s12_cutEndCitadel2)
{
    scr12_MuteBGM();
    
    with (o12__Game)
        scrSfx(soundQuake, 80);
    
    alarm[0] = -1;
    sprite_index = s12_cutEndCitadel3;
    state = 2;
    shakeCount = 0;
    miscCount = 240;
    instance_create(camera_get_view_x(view_get_camera(0)) - 256, camera_get_view_y(view_get_camera(0)) + 96, o12_cutHorsesFour3);
}
