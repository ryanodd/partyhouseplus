if (faceLeft)
{
    instance_create(x - 8, y + 12, oFX_Pow);
    scrCreateBullet(o26_shotPuck, x - 8, y + 12, -1, o26__Player.x, o26__Player.y, 2);
}
else
{
    instance_create(x + 8, y + 12, oFX_Pow);
    scrCreateBullet(o26_shotPuck, x + 8, y + 12, -1, o26__Player.x, o26__Player.y, 2);
}
