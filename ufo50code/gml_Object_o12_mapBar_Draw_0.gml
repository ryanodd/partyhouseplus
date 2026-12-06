if (instance_exists(oGame))
{
    if (oGame.fadeIn || oGame.fadeOut)
        exit;
}

if (yesNoWaiting)
{
    with (o12__Game)
        scr12_DrawTeeth(264);
}
