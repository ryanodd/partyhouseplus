depth = 50;
xx = x + 8;
yy = y + 8;
dir = 90;
mine[0] = instance_create(x, y - 40, o34_eMine);
mine[1] = instance_create(x, y + 40, o34_eMine);

if (global.g34_loop == 0)
{
    loopP = 0;
}
else
{
    loopP = 1;
    mine[2] = instance_create(x, y + 40, o34_eMine);
}
