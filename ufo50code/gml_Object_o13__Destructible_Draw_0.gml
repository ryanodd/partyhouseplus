var xDraw = x;
var yDraw = y;

if (tInvincibleHit > 0)
{
    xDraw += scrChoose(-1, -1, 0, 1, 1);
    yDraw += scrChoose(-1, -1, 0, 1, 1);
}

scrFlicker(id, 16777215, 0, 10, xDraw, yDraw, 1, 1, 0);
