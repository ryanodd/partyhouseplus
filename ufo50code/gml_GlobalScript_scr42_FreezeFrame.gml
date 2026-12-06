function scr42_FreezeFrame(arg0)
{
    with (o42_Game)
    {
        freezeFrame = arg0;
        
        with (o42__Player)
        {
            event_user(0);
            disableAll = true;
        }
        
        with (o42__FX)
            disableAll = true;
        
        with (o42__Weapon)
            disableAll = true;
        
        with (o42_ExplosionBig)
            disableAll = true;
        
        with (o42_WallTorch)
            disableAll = true;
        
        with (o42_Ring)
            disableAll = true;
        
        with (o42_PlatformMoving)
            disableAll = true;
        
        with (o42_LandMine)
            disableAll = true;
    }
}
