event_inherited();
deltaY = 0;

if (delayTimer)
    delayTimer--;

if (!delayTimer)
{
    image_speed = 0.5;
    scrJTopDown_Accelerate(id, moveDir, 0.18, false, 15);
}

var gatorade = instance_place(x, y, o43_Gatorade);

with (gatorade)
{
    spinning = true;
    scrJTopDown_Accelerate(id, other.moveDir, abs(other.deltaX), true, 15);
    carriedByGear = true;
}

var bb = instance_place(x, y, o43_Beanbag);

with (bb)
{
    scrJTopDown_Accelerate(id, other.moveDir, abs(other.deltaX), true, 15);
    carriedByGear = true;
}

bb = instance_place(x, y, o43_BeanbagSliding);

with (bb)
{
    scrJTopDown_Accelerate(id, other.moveDir, abs(other.deltaX), true, 15);
    carriedByGear = true;
}

var banana = instance_place(x, y, o43_BananaPeel);

with (banana)
{
    scrJTopDown_Accelerate(id, other.moveDir, abs(other.deltaX), true, 15);
    carriedByGear = true;
}

var sp = instance_place(x, y, o43_SpecialFlaming);

with (sp)
{
    scrJTopDown_Accelerate(id, other.moveDir, abs(other.deltaX), true, 15);
    carriedByGear = true;
}

sp = instance_place(x, y, o43_SpecialBomb);

with (sp)
{
    scrJTopDown_Accelerate(id, other.moveDir, abs(other.deltaX), true, 15);
    carriedByGear = true;
}

sp = instance_place(x, y, o43_SpecialBoomerang);

with (sp)
{
    scrJTopDown_Accelerate(id, other.moveDir, abs(other.deltaX), true, 15);
    carriedByGear = true;
}

sp = instance_place(x, y, o43_SpecialBanana);

with (sp)
{
    scrJTopDown_Accelerate(id, other.moveDir, abs(other.deltaX), true, 15);
    carriedByGear = true;
}

if ((moveDir == LEFT && x <= 184) || (moveDir == RIGHT && x >= 184))
{
    with (o43__CourtObject)
    {
        if (carriedByGear)
        {
            deltaX = 0;
            deltaY = 0;
        }
    }
    
    instance_destroy();
}
