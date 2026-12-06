if ((o45__Game.recoveriesExtra + recoveries) > 0)
{
    with (o45__Game)
        scrSfx(soundRevive, 70);
    
    with (o45__EnemyShot)
        instance_destroy();
    
    if (o45__Game.recoveriesExtra > 0)
        o45__Game.recoveriesExtra--;
    else
        recoveries--;
    
    o45__Game.deaths += 1;
    o45__Game.missionDeaths += 1;
    x = o45__Game.areaX + 16;
    y = o45__Game.areaY + (o45__Game.areaHeight * 0.5);
    
    if (place_meeting(x + 16, y, o45__EnemyRoad) || place_meeting(x + 64, y, o45__EnemyRoad))
    {
        if (!place_meeting(x + 16, y - 72, o45__EnemyRoad) && !place_meeting(x + 64, y - 72, o45__EnemyRoad))
            y -= 72;
        else
            y += 72;
    }
    
    hp = hpMax;
    state = 0;
    
    with (instance_create(x + 32, y - 32, o45_Alert))
        sprite_index = s45_OwlMedal;
    
    stunned = false;
    hux_intro = 0;
    hux_dialog = -2;
    x = camera_get_view_x(view_get_camera(0)) - 64;
    
    if (room == rm45_CyberOwls)
        z = 64;
}
else
{
    visible = false;
    scr45_MissionFail();
}
