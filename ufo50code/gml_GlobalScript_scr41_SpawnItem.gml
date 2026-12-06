function scr41_SpawnItem(arg0)
{
    subType = arg0;
    
    if (level <= global.mmUpgrades[subType])
        level = global.mmUpgrades[subType] + 1;
    
    if (level > UP_LEVELS[subType])
        level = UP_LEVELS[subType];
    
    image_index = (UP_IMAGES[subType] + level) - 1;
}
