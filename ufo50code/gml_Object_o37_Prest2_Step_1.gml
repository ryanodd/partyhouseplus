if (instance_exists(o37_Game))
{
    if (o37_Game.currRun == 0)
        instance_destroy();
    else
        level = o37_Game.prest2;
}
