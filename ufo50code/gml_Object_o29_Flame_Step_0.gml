if (instance_place(x, y, o29_PlayerTurnToStone))
{
    instance_create(x, y, o29_FlameUnlit);
    instance_destroy();
    exit;
}

if (instance_place(x, y, o29__SolidObject))
{
    instance_create(x, y, o29_FlameUnlit);
    instance_destroy();
    exit;
}

if (instance_place(x, y, o29__Water))
{
    instance_create(x, y, o29_FlameUnlit);
    instance_destroy();
    exit;
}
