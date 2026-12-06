if (sprite_index == s07_eBossFlipSlice)
{
    sprite_index = s07_eBossFlip;
    moveCount = (hp div 10) * 2;
    
    if (sliceCount > 0)
    {
        state = 2;
        
        if (state == 2)
        {
            sprite_index = s07_eBossFlipSlice;
            image_index = 0;
            sliceCount--;
        }
    }
    else
    {
        sliceCount = (max(100, maxHP - hp) div 100) - 1;
        state = 1;
    }
    
    var obj;
    
    if (faceLeft)
        obj = scrCreateBullet(o07_eBossFlipWave, x - 32, y, 180, -1, -1, 4);
    else
        obj = scrCreateBullet(o07_eBossFlipWave, x + 32, y, 0, -1, -1, 4);
    
    obj.faceLeft = faceLeft;
    
    if (o07_Player.x < x)
        faceLeft = true;
    else
        faceLeft = false;
}
