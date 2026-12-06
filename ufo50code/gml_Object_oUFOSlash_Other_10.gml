scrUFOPush(oUFO);
scrUFOSlashCol(oEnemy);
scrUFOSlashCol(oUFOCrumble);
scrUFOSlashCol(oUFOBall);
scrUFOSlashCol(oUFOJewel);
scrUFOSlashCol(oUFOPillar);

if (global.currGameID == 3)
    event_user(1);

var wall = collision_rectangle(x - 1, y - 1, x + 1, y + 1, oBlockPar, 1, 1);

if (instance_exists(wall))
{
    if (!hit)
    {
        dad.xSpeed += -(face * 0.5);
        hit = true;
    }
}
