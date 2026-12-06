function scr09_GameFadeIn()
{
    if (!instance_exists(oGame))
    {
        return false;
    }
    else if (oGame.fadeIn)
    {
        with (o09__npcDog)
            instance_destroy();
        
        return true;
    }
    else
    {
        return false;
    }
}
