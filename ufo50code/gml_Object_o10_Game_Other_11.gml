if (keyboard_check_pressed(ord("1")))
    debugOn = !debugOn;

if (!debugOn)
    exit;

if (keyboard_check_pressed(ord("2")))
{
    if (keyboard_check(vk_shift))
    {
        has_missileSys = false;
        has_radarSys = false;
        has_busterSys = false;
        has_chargeSys = false;
        has_fuelSys = false;
        has_boostSys = false;
        has_armorSys = false;
        has_lightSys = false;
        has_drillSys = false;
        has_aimSys = false;
        missileSys = false;
        radarSys = false;
        busterSys = false;
        chargeSys = false;
        fuelSys = false;
        boostSys = false;
        armorSys = false;
        lightSys = false;
        drillSys = false;
        aimSys = false;
        currArmor = armorSys;
        fuelTanks -= 5;
        fuelTanksMax -= 5;
        fuelTanksLerp = fuelTanksMax;
        currFuelLerp = fuelMax;
        torpRange -= 10;
        itemCapacity = 2;
    }
    else
    {
        has_missileSys = true;
        has_radarSys = true;
        has_busterSys = true;
        has_chargeSys = true;
        has_fuelSys = true;
        has_boostSys = true;
        has_armorSys = true;
        has_lightSys = true;
        has_drillSys = true;
        has_aimSys = true;
        missileSys = true;
        radarSys = false;
        busterSys = true;
        chargeSys = false;
        fuelSys = false;
        boostSys = false;
        armorSys = false;
        lightSys = false;
        drillSys = false;
        aimSys = false;
        currArmor = armorSys;
        fuelTanks += 5;
        fuelTanksMax += 5;
        fuelTanksLerp = fuelTanksMax;
        currFuelLerp = fuelMax;
        torpRange += 10;
        itemCapacity = 4;
    }
}

if (keyboard_check_pressed(ord("3")))
{
    if (keyboard_check(vk_shift))
        bossWins--;
    else
        bossWins++;
}

if (keyboard_check_pressed(ord("4")))
    collectedEggs = 19;

if (keyboard_check_pressed(ord("5")))
    state = 100;

if (keyboard_check_pressed(ord("9")))
    noclip_mode = !noclip_mode;
