function scrUFOeDamageB(arg0, arg1)
{
    var _damage = arg0;
    var _freeze = arg1;
    
    if (life == -1)
        exit;
    
    if (_freeze)
        scrFFrame(10);
    
    if (life > _damage)
    {
        life -= _damage;
        dflash = 1;
    }
    else if (global.currGameID == 38)
    {
        scr38_ItemConstants();
        
        if (global.g38_item[ITEM_FUEL_LEECHER] && instance_exists(oUFO))
            scr38_ResourceGet(1, 100);
        
        if (coinValue > 0)
        {
            var _nCoin;
            
            if (!global.g38_item[ITEM_COIN_BOOSTER])
                _nCoin = coinValue;
            else
                _nCoin = ceil(coinValue * 1.5);
            
            repeat (_nCoin)
                instance_create_depth(x, y, 0, o38_Coin);
        }
        
        var _soundOn;
        
        if (scrOnScreenEx(16))
            _soundOn = true;
        else
            _soundOn = false;
        
        scr38_deathAnim(dAnim, _soundOn);
        instance_destroy();
    }
}
