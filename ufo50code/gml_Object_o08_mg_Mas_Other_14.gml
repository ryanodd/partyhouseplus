for (var n = 0; n < 50; n++)
{
    var i = rand(0, 11);
    var j = rand(0, 7);
    
    if (!collision_point(playX + (i * 4) + 2, playY + (j * 4) + 2, o08_mgPlayer, false, true) && !collision_point(playX + (i * 4) + 2, playY + (j * 4) + 2, o08_mgEnemy, false, true) && !collision_point(playX + (i * 4) + 2, playY + (j * 4) + 2, o08_mgPlayerShot, false, true) && !collision_point(playX + (i * 4) + 2, playY + (j * 4) + 2, o08_mgSpawner, false, true))
    {
        obj = instance_create(playX + (i * 4), playY + (j * 4), o08_mgPlayerShot);
        
        with (obj)
        {
            image_index = 11;
            collectible = true;
            onCollect = ON_COLLECT_GENERATE_NEW;
        }
        
        break;
    }
}
