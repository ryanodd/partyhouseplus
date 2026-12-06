function scrMenuCreate(arg0, arg1)
{
    TYPE_EMPTY = 0;
    TYPE_SINGLE = 1;
    TYPE_SINGLE_CONFIRM = 2;
    TYPE_DUAL = 3;
    TYPE_DUAL_INT = 4;
    TYPE_DUAL_KEY = 5;
    TYPE_DUAL_JOY = 6;
    TYPE_DUAL_CENTER = 7;
    TYPE_METER = 8;
    TYPE_PLAYER = 9;
    TYPE_INFO_HEADER = 10;
    TYPE_INFO_CONTENT = 11;
    TYPE_DUAL_DETECT = 12;
    menuHeader = arg0;
    menuSel = arg1;
    menuIndex = 0;
    menuSelBot = -1;
    itemType = false;
    itemName = false;
    itemValues = false;
    itemIndex = false;
    itemSelectable = false;
}
