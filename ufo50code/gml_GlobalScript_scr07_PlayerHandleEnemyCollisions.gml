function scr07_PlayerHandleEnemyCollisions()
{
    if (sprite_index == s07_pFace || sprite_index == s07_pRead || sprite_index == s07_pRespawn || sprite_index == s07_pWalkIn || sprite_index == s07_pTeleEnter || sprite_index == s07_pTeleExit)
        exit;
    
    if (place_meeting(x, y, o07__Enemy) || place_meeting(x, y, o07__EnemyMoveable) || place_meeting(x, y, o07__EnemyShot))
    {
        var _collideList = ds_list_create();
        
        with (o07__Enemy)
        {
            if (place_meeting(x, y, other.id))
                ds_list_add(_collideList, id);
        }
        
        with (o07__EnemyMoveable)
        {
            if (place_meeting(x, y, other.id))
                ds_list_add(_collideList, id);
        }
        
        with (o07__EnemyShot)
        {
            if (place_meeting(x, y, other.id))
                ds_list_add(_collideList, id);
        }
        
        var i = 0;
        var j = ds_list_size(_collideList);
        
        for (; i < j; i++)
        {
            var _collideWith = ds_list_find_value(_collideList, i);
            
            switch (_collideWith.object_index)
            {
                case o07__EnemyShot:
                    if (crouching && !(other.y <= y && flip) && !(other.y >= y && !flip))
                        continue;
                    
                    break;
                
                case o07_eElec:
                case o07_eElecVert:
                    if (sprite_index == s07_pElecField)
                        continue;
                    
                    if (_collideWith.sprite_index == s07_eElec)
                    {
                        if ((_collideWith.y + (_collideWith.sprite_height * 0.5)) > y)
                            vspd = -5;
                        else
                            vspd = 5;
                    }
                    else if (_collideWith.sprite_index == s07_eElecVert)
                    {
                        if ((_collideWith.x + (_collideWith.sprite_width * 0.5)) > x)
                            hspd = -5;
                        else
                            hspd = 5;
                    }
                    
                    break;
                
                case o07_eBossX_Phase1:
                case o07_eBossX_Phase2:
                    if (_collideWith.state == 2)
                    {
                        _collideWith.grabPlayer = true;
                        _collideWith.hspd = 0;
                        _collideWith.state = 9;
                        _collideWith.moveCount = 60;
                        tumbled = true;
                        crouching = false;
                        continue;
                    }
                
                case o07_eBossFlip:
                case o07_eBossBig:
                case o07_eBossHang:
                case o07_eBossWiz:
                case o07_eBossX_Phase3:
                    if (_collideWith.state == UnknownEnum.Value_m99 || _collideWith.state < 1 || (_collideWith.object_index == o07_eBossX_Phase3 && (o07__Game.areaX != (o07__Game.screenWidth * 7) || o07__Game.areaWidth != (o07__Game.screenWidth * 3))))
                        continue;
                    
                    break;
            }
            
            scr07_PlayerHurt(_collideWith, _collideWith.damage);
        }
        
        ds_list_destroy(_collideList);
    }
}

enum UnknownEnum
{
    Value_m99 = -99
}
