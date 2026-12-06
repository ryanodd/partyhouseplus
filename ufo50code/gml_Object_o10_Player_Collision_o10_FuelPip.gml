scrSfx(sfx_collect00, 50, false, false);

with (o10_Game)
{
    var fuelUp = 384;
    var fuelDiff = fuelMax - currFuel;
    
    if (fuelDiff < fuelUp)
    {
        if (fuelTanks < fuelTanksMax)
        {
            fuelUp -= fuelDiff;
            fuelTanks += 1;
            currFuel = fuelUp;
            fuelTanksLerp = fuelTanks;
            currFuelLerp = currFuel;
        }
        else
        {
            currFuel = fuelMax;
        }
    }
    else
    {
        currFuel += fuelUp;
    }
}

with (other)
    instance_destroy();
