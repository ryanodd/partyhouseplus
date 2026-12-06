if (state != -99 && !instance_exists(o27_PlayerBump))
{
    scrSfx(sfx_bonk00, 80);
    
    if (!global.attractMode)
    {
        muteBGM();
        scrSaveGame(0);
        state = -99;
        alarm[0] = 60;
    }
    
    with (o27_Player)
    {
        visible = false;
        obj = instance_create(x, y, o27_PlayerBump);
        
        if (z > 0)
            obj.z = z;
        
        with (obj)
            move_snap(16, 16);
    }
    
    with (o27_bgWitch)
        sprite_index = s27_bgWitchJump;
}
