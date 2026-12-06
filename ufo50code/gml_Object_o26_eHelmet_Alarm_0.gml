if (faceLeft && collision_point(x - 12, y, o26__Wall, false, true))
    faceLeft = false;

if (!faceLeft && collision_point(x + 12, y, o26__Wall, false, true))
    faceLeft = true;

if (faceLeft)
{
    instance_create(x - 12, y, oFX_Pow);
    scrCreateBullet(o26_shotFootball, x - 12, y, 160, -1, -1, 3);
}
else
{
    instance_create(x + 12, y, oFX_Pow);
    scrCreateBullet(o26_shotFootball, x + 12, y, 20, -1, -1, 3);
}
