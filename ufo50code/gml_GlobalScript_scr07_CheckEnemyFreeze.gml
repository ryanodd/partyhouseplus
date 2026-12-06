function scr07_CheckEnemyFreeze(arg0, arg1, arg2)
{
    if (instance_exists(oTextBox) || (verify(o07__Game) && (o07__Game.state != UnknownEnum.Value_0 || o07__Game.introPlaying != 0)) || (verify(o07_Player) && (o07_Player.sprite_index == s07_pRespawn || o07_Player.sprite_index == s07_pWalkIn || o07_Player.sprite_index == s07_pTeleEnter || o07_Player.sprite_index == s07_pTeleExit)))
    {
        if (arg0)
        {
            x -= hspeed;
            y -= vspeed;
        }
        
        if (object_get_parent(object_index) == o07__EnemyMoveable)
        {
            x -= hspd;
            y -= vspd;
        }
        
        if (arg1)
            image_index -= image_speed;
        
        if (arg2)
        {
            for (var i = 0; i < 12; i++)
            {
                if (alarm[i] > 0)
                    alarm[i]++;
            }
        }
        
        return true;
    }
    
    return false;
}

enum UnknownEnum
{
    Value_0
}
