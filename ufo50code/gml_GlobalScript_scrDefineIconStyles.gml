function scrDefineIconStyles()
{
    var n = 0;
    global.JOY_TYPE_XBOX = n;
    global.JOY_TYPE_SPRITE[n] = sJoyIconsXBox;
    global.JOY_TYPE_NAME[n] = scrString("joy_type_xbox");
    n++;
    global.JOY_TYPE_PLAYSTATION = n;
    global.JOY_TYPE_SPRITE[n] = sJoyIconsPS;
    global.JOY_TYPE_NAME[n] = scrString("joy_type_playstation");
    n++;
    global.JOY_TYPE_GENERIC = n;
    global.JOY_TYPE_SPRITE[n] = sJoyIconsGeneric;
    global.JOY_TYPE_NAME[n] = scrString("joy_type_generic");
    n++;
}
