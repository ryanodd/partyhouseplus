if (state > 0)
{
    with (oEnemy)
        instance_destroy();
    
    if (instance_exists(o40_Mas))
    {
        o40_Mas.gameend = 1;
        o40_Mas.reSpawn = 0;
    }
    
    if (instance_exists(oPlayer))
        oPlayer.state = 99;
    
    with (o40_BatFriend)
        image_speed = 0;
}
