var og = on_ground;
var landed = false;

if (flip)
{
    on_ground = vspd <= 0 && checkAbove();
    aimVert = 0;
}
else
{
    on_ground = vspd >= 0 && checkBelow();
    aimVert = 0;
}

if (on_ground && on_ground != og)
{
    yLandPrev = yLand;
    yLand = y;
    
    if (flipped)
    {
        landed = true;
        flipped = false;
        
        if (o07__Game.modSlot[3] == 1)
        {
            with (o07__Game)
                scrSfx(soundPlayerMeteorLand, 60, false, false);
            
            var obj = instance_create(x, y, o07_pMeteorSlam);
            
            if (flip)
                obj.image_angle = 180;
            
            scrCreateBullet(o07_pCrashGen, x - 10, y, 180, 0, 0, 6);
            scrCreateBullet(o07_pCrashGen, x + 10, y, 0, 0, 0, 6);
        }
    }
}

if (leechNum > 0)
{
    leechNum -= 0.5;
    
    if (leechNum <= 0)
    {
        with (o07__Game)
            hp = approach(hp, hpMax, 1);
        
        global.g07_totalLeechCount++;
        leechNum = -1;
    }
}
