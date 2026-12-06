function scr36_CreateBonus(arg0, arg1, arg2, arg3)
{
    var gridY = floor((arg0 + 2) / 9);
    var gridX = (arg0 + 2) - (gridY * 9);
    var xx;
    
    if (arg0 == -1)
        xx = (32 * gridX) + 12;
    else if (arg1 > 0)
        xx = (32 * gridX) + 24;
    else
        xx = (32 * gridX) + 16;
    
    var yy = (32 * gridY) + (12 * arg3) + 32;
    bonus = instance_create(xx, yy, o36_PointBonus);
    bonus.value = arg1;
    bonus.color = arg2;
    return bonus;
}
