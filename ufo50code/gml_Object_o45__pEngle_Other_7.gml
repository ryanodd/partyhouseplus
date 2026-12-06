if (sprite_index == s45_pEngleRoll)
{
    sprite_index = s45_pEngleStandUp;
    speed = 0;
    image_speed = 0.2;
}
else if (sprite_index == s45_pEngleStandUp)
{
    sprite_index = s45_pEngleStand;
    image_speed = 0.1;
}
else if (sprite_index == s45_pEngleThrow)
{
    sprite_index = s45_pEngleStand;
    image_speed = 0.1;
}
else if (sprite_index == s45_pEngleDie)
{
    sprite_index = s45_pEngleDead;
    image_index = 0;
    image_speed = 0.01;
}
else if (sprite_index == s45_pEngleDead)
{
    if ((o45__Game.recoveriesExtra + recoveries) > 0)
    {
        with (o45__Game)
            scrSfx(soundRevive, 70);
        
        with (o45_eShotFront)
            instance_destroy();
        
        with (o45_eCrosshair)
            instance_destroy();
        
        with (o45_eWNade)
            instance_destroy();
        
        sprite_index = s45_pEngleStandUp;
        image_index = 0;
        image_speed = 0.1;
        invincibility = 180;
        holdingNade = false;
        blink = 180;
        dead = false;
        alarm[0] = -1;
        alarm[11] = 1;
        
        if (o45__Game.recoveriesExtra > 0)
            o45__Game.recoveriesExtra--;
        else
            recoveries--;
        
        o45__Game.hp = o45__Game.hpMax;
        o45__Game.deaths += 1;
        o45__Game.missionDeaths += 1;
        
        with (instance_create(x, y - 32, o45_Alert))
            sprite_index = s45_OwlMedal;
    }
    else if (o45__Game.state != o45__Game.GAMESTATE_GAME_OVER)
    {
        scr45_MissionFail();
        
        with (o45__pCrosshair)
            instance_destroy();
    }
}
