with (o41_Game)
    scrSfx(soundRobberThrow, 31);

throwObj = scr41_ObjectThrow(obj, x + obj.shiftX, (y + obj.shiftY) - 28, 4 * faceDirection, -1, faceDirection);

with (throwObj)
{
    throwDamage++;
    owner = other.id;
}

scrJPlat_ObjectExitWall(throwObj, true);
throwTimer = -64;
scr41_ObjectClear(obj);
