function scrDefinePillars()
{
    var n = 0;
    global.PILLAR_EPIC = n;
    global.PILLAR_NAMES[n] = scrString("filter_name_epic");
    n++;
    global.PILLAR_QUICK = n;
    global.PILLAR_NAMES[n] = scrString("filter_name_quick");
    n++;
    global.PILLAR_THINKY = n;
    global.PILLAR_NAMES[n] = scrString("filter_name_thinky");
    n++;
    global.PILLAR_REFLEX = n;
    global.PILLAR_NAMES[n] = scrString("filter_name_reflex");
    n++;
    global.NUM_PILLARS = n;
}
