exit;

if (state == STATE_GAMES && global.selSort == global.SORT_PET)
    exit;

if (state == STATE_LOGO || state == STATE_PROFILE)
{
}
else if (state == STATE_DEBUG)
{
    scrSwitchSub(SUB_EXIT);
}
else if (state == STATE_GAMES)
{
    global.selSort = global.sortDefault;
    scrSwitchSub(SUB_SORT_PERFORM);
    SUB_INIT = 0;
    SUB_NAV = 1;
    SUB_NAV_CARTS = 2;
    SUB_EXIT = 3;
    maxTime = 0;
    scrSwitchState(STATE_DEBUG);
}
