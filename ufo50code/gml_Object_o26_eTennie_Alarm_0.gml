if (verify(player))
{
    var xShot;
    
    if (faceLeft)
        xShot = x - 16;
    else
        xShot = x + 16;
    
    var dirShot = point_direction(xShot, y, player.x, player.y);
    dirShot = scrWrap(scrQuantize(dirShot, 10), 360);
    
    if (faceLeft)
        dirShot = clamp(dirShot, 100, 260);
    else if (dirShot < 180)
        dirShot = clamp(dirShot, 80, 0);
    else
        dirShot = clamp(dirShot, 280, 360);
    
    var shot = instance_create(xShot, y, o26_shotTennis);
    shot.direction = dirShot;
    shot.speed = 2;
    instance_create(xShot, y, oFX_Pow);
}
