var xr = (floor(x / 16) * 16) + 8;
var yr = (floor(y / 16) * 16) + 8;

if (abs(x - xr) <= 8 && abs(y - yr) <= 8)
{
    if (place_meeting(xr, yr, o31_Pit))
    {
        if (!place_meeting(xr, yr, o31_eFirewallWarn))
            instance_create(xr - 8, yr - 8, o31_eFirewallWarn);
    }
    else if (!place_meeting(xr, yr, o31_eFirewall) && !place_meeting(xr, yr, oBlockPar) && !place_meeting(xr, yr - 16, oBlockPar))
    {
        instance_create(xr, yr, o31_eFirewall);
    }
}

if (instance_place(x, y, oBlockPar) || !scrOnScreenEx(0))
    instance_destroy();
