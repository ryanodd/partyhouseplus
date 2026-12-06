function scr16_WarpStep(arg0, arg1)
{
    xTest = arg0;
    yTest = arg1;
    var teleport = instance_place(xTest, yTest, o16_Teleport);
    
    if (instance_exists(teleport))
    {
        with (o16_Mas)
            scrSfx(soundTeleport, 50);
        
        tele[0] = teleport.xx;
        tele[1] = teleport.yy;
        
        if (!teleport.visible)
        {
            teleport.visible = true;
            teleport.tVis = 60;
        }
        
        if (teleport.camChange)
        {
            with (o16_Mas)
                yv -= 224;
        }
    }
    
    var rotato = instance_place(xTest, yTest, o16_Rotato);
    
    if (instance_exists(rotato))
        dir = rotato.dir;
    
    var coffee = collision_rectangle(xTest + 4, yTest + 4, xTest + 12, yTest + 12, o16_Coffee, false, true);
    
    if (instance_exists(coffee))
    {
        with (o16_Mas)
            scrSfx(soundCoffeeCollect, 80);
        
        coffeeCollect = true;
        var fx = instance_create(coffee.x, coffee.y, o16_FxExplosion);
        fx.visible = false;
        
        with (coffee)
            instance_destroy();
    }
    
    var enemy = collision_rectangle(xTest + 4, yTest + 4, xTest + 12, yTest + 12, oEnemy, false, true);
    
    if (instance_exists(enemy))
    {
        if (die != -1)
            die = 1;
    }
    
    var haz = collision_rectangle(xTest + 4, yTest + 4, xTest + 12, yTest + 12, oHarm, false, true);
    
    if (instance_exists(haz))
    {
        if (die != -1)
            die = 1;
    }
}
