function scrMenuSpacer()
{
    itemType[menuIndex] = TYPE_EMPTY;
    itemName[menuIndex] = "";
    itemIndex[menuIndex] = 0;
    itemValues[menuIndex] = array_create(0);
    itemSelectable[menuIndex] = false;
    itemHeight[menuIndex] = argument[0];
    menuIndex++;
    menuSelBot++;
    return menuSelBot;
}
