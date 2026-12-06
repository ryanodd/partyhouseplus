if (other.animState != UnknownEnum.Value_13 && other.animState != UnknownEnum.Value_15 && other.animState != UnknownEnum.Value_16 && other.hp > 0 && other.z == 0)
{
    scr09_HitSound(0);
    
    with (other)
    {
        hp -= 1;
        speed = 0;
        image_index = 0;
        image_speed = 0.5;
        scr09_SetAnim(UnknownEnum.Value_13, 13, 14, 5);
        stunCount = 40;
        
        if (hp < 1)
            knockdown = true;
    }
    
    if (knockdown)
    {
        if (faceLeft)
        {
            with (other)
                scr09_ThrowChar(0, -3, 5, false);
        }
        else
        {
            with (other)
                scr09_ThrowChar(0, 3, 5, false);
        }
    }
    
    var _x = other.x + randSpace(12);
    var _y = (other.y - 16) + randSpace(6);
    instance_create(_x, _y, o09_fxBlood);
    
    with (owner)
    {
        hitConfirm = true;
        comboCount = comboCountMax;
    }
}

enum UnknownEnum
{
    Value_13 = 13,
    Value_15 = 15,
    Value_16
}
