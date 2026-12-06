if (faceLeft)
{
    instance_create(x - 8, y, oFX_Pow);
    scrCreateBullet(o26_shotPut, x - 8, y, 160, -1, -1, 3);
}
else
{
    instance_create(x + 8, y, oFX_Pow);
    scrCreateBullet(o26_shotPut, x + 8, y, 20, -1, -1, 3);
}
