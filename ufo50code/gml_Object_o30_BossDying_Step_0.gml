timer++;

if (timer >= 200)
{
    repeat (12)
    {
        var xPos = x + scrChoose(-32, -24, -16, -8, 0, 8, 16, 24, 32);
        var yPos = y + scrChoose(-32, -24, -16, -8, 0, 8, 16, 24, 32);
        var explosion = scrFX(s30_EnemyDie, 0.2, xPos, yPos);
    }
    
    instance_destroy();
    exit;
}

if ((timer % 8) == 0)
{
    var xPos = x + scrChoose(-32, -24, -16, -8, 0, 8, 16, 24, 32);
    var yPos = y + scrChoose(-32, -24, -16, -8, 0, 8, 16, 24, 32);
    var explosion = scrFX(s30_EnemyDie, 0.2, xPos, yPos);
}

with (o30_Game)
    screenShake = 8;
