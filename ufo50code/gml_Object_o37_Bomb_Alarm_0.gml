if (scrOnScreenEx(0))
{
    if (playSound)
    {
        if (verify(o37_Game))
        {
            scrSfx(o37_Game.soundBombExplode, 45);
            
            with (o37_Bomb)
                playSound = false;
        }
    }
    
    if (instance_exists(oPlayer))
    {
        if (distance_to_point(oPlayer.x, oPlayer.y) < 32)
        {
            var obj = instance_create(x, y, o37__EnemyShot);
            obj.damage = 60;
            obj.visible = false;
            
            with (obj)
                move_towards_point(oPlayer.x, oPlayer.y, 16);
        }
    }
    
    instance_create(x, y, oFX_ExplosionBig);
    instance_create(x - 16, y - 16, oFX_CloudPuff);
    instance_create(x + 16, y - 16, oFX_CloudPuff);
    instance_create(x - 16, y + 16, oFX_CloudPuff);
    instance_create(x + 16, y + 16, oFX_CloudPuff);
}

instance_destroy();
