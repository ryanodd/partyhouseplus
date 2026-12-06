function scr09_CreatePow(arg0, arg1)
{
    if (!instance_exists(oFX_Pow))
        instance_create(arg0, arg1, oFX_Pow);
}
