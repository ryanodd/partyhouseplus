tumbled = 0;

if ((vspd < 0 && !flip) || (vspd > 0 && flip))
{
    if (!headBonk)
    {
        headBonk = true;
    }
    else
    {
    }
}
else
{
    headBonk = false;
    vspd = 0;
}
