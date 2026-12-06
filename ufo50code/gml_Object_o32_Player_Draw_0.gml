if (!drowned && !obscured)
{
    var mySprite = s32_pCar;
    
    if (tDamaged > 0)
        mySprite = s32_pCarDamage;
    
    var xDraw = round(x);
    var yDraw = round(y);
    
    if (tCollisionShakeX > 0)
        xDraw += scrChoose(-1, 1);
    
    if (tCollisionShakeY > 0)
        yDraw += scrChoose(-1, 1);
    
    yDraw += yRattleOffset;
    yDraw -= zHeight;
    
    if ((tIframes % 8) < 6)
        draw_sprite(mySprite, image_index, xDraw, yDraw);
}
