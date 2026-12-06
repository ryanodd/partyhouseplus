var p = instance_place(x, y, o01__Player);

if (p && inactiveCount == 0)
{
    scrSfx(sfx_warp01, 70);
    inactiveCount = 60;
    
    with (p)
    {
        var otherTele = instance_place(other.xDest, other.yDest, o01_Teleporter);
        
        if (instance_exists(otherTele))
        {
            x = otherTele.x;
            y = otherTele.y;
            otherTele.inactiveCount = other.inactiveCount;
            teleporterInvincibilityCount = 8;
            speed = 0;
            hspd = 0;
            vspd = 0;
        }
    }
}

if (inactiveCount > 0)
{
    inactiveCount--;
    
    if (inactiveCount == 0 && p)
        inactiveCount = 18;
}
