function scr25_AcidShot()
{
    speed = 0;
    var obj = instance_create(x, y, o25_zAcidShot);
    obj.type = type;
    
    if (direction > 20 && direction < 70)
        obj.direction = 45;
    else if (direction > 110 && direction < 160)
        obj.direction = 135;
    else if (direction > 200 && direction < 250)
        obj.direction = 225;
    else if (direction > 290 && direction < 340)
        obj.direction = 315;
    else if (direction >= 70 && direction <= 110)
        obj.direction = 90;
    else if (direction >= 160 && direction <= 200)
        obj.direction = 180;
    else if (direction >= 250 && direction <= 290)
        obj.direction = 270;
    else
        obj.direction = 0;
    
    obj.speed = 2;
    stunCount = stunCountMax;
}
