function scr11_activate(arg0)
{
    if (arg0 == 0)
    {
        with (oEnemy)
            active = true;
        
        with (o11_mPlat)
            active = true;
    }
    else
    {
        with (oEnemy)
            active = false;
        
        with (o11_mPlat)
            active = false;
        
        with (o11_Bullet01)
            instance_destroy();
        
        with (o11_Bullet02)
            instance_destroy();
        
        with (o11_Bullet03)
            instance_destroy();
        
        with (o11_Axe)
            instance_destroy();
    }
}
