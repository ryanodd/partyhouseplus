function scr22_AmmoChange(arg0)
{
    ammo += arg0;
    
    if (ammo < 0)
        ammo = 0;
    
    if (ammo > ammoMax)
        ammo = ammoMax;
    
    with (o22__Player)
    {
        if (id != other.id && team == other.team)
            ammo = other.ammo;
    }
    
    return ammo;
}
