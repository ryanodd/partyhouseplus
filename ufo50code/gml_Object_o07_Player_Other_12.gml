var _numMods = 0;

for (var _i = 0; _i < 4; _i++)
{
    if (o07__Game.modSlot[_i] != 0)
        _numMods += 1;
}

if (_numMods > 3)
{
    with (o07__Game)
    {
        if (missionCurr <= 4)
        {
            missionCurr = 4;
            missionTextID = "mission_mods_4";
            missionText = scrString(missionTextID);
        }
    }
}
else if (_numMods > 2)
{
    with (o07__Game)
    {
        if (missionCurr <= 3)
        {
            missionCurr = 3;
            missionTextID = "mission_mods_3";
            missionText = scrString(missionTextID);
        }
    }
}
else if (_numMods > 1)
{
    with (o07__Game)
    {
        if (missionCurr <= 2)
        {
            missionCurr = 2;
            missionTextID = "mission_mods_2";
            missionText = scrString(missionTextID);
        }
    }
}
