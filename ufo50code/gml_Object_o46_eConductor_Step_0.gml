event_inherited();

if (state < 0)
    exit;

if (state == 0)
{
    if (instance_exists(oPlayer) && instance_exists(o46_Mas))
    {
        if (o46_Mas.camMode == 0)
            state = 1;
    }
    
    exit;
}
else if (state == 1)
{
    if (t++ == 60)
    {
        t = 0;
        state = 2;
    }
    
    exit;
}

if (tGhost-- == 0)
{
    tGhost = scrChoose(90, 180, 210, 300);
    var ghost = instance_create(camera_get_view_x(view_get_camera(0)) + 400, camera_get_view_y(view_get_camera(0)) + (scrIRandomRange(5, 9) * 16), o46_ePhantom);
    ghost.spdScroll = -0.5;
    ghost.worth = 0;
}

if (cartState == 0)
{
    if (tCart-- == 0)
    {
        tCart = 0;
        cNum = scrIRandomRange(0, 7);
        cartState++;
    }
}
else if (cartState == 1)
{
    tCartImg += 0.25;
    
    if (tCartImg >= 2)
        tCartImg -= 2;
    
    if (tCart++ == 29)
    {
        tCart = ds_list_find_value(dsCart, cartSpawnNum);
        cartSpawnNum++;
        
        if (cartSpawnNum == 2)
        {
            cartSpawnNum = 0;
            scrShuffle(dsCart);
        }
        
        var cart = instance_create(xCart[cNum] + 8, yCart[cNum] + 8, o46_eCart);
        cart.direction = dirCart[cNum];
        cart.worth = 0;
        tCartImg = 0;
        cartState = 0;
    }
}

if (photoed)
{
    y = yy + ySine;
    tDraw = 90;
    
    if (tPhoto < 120)
    {
        tPhoto++;
    }
    else
    {
        tPhoto = 0;
        photoed = false;
    }
    
    exit;
}

if (unveil == 1)
{
    tUnveil = 0;
    y = camera_get_view_y(view_get_camera(0)) - 16;
    image_speed = 0.5;
    unveil = 2;
}
else if (unveil == 2)
{
    if (tUnveil++ == 30)
    {
        tUnveil = 0;
        image_speed = 0;
        image_index = 1;
        unveil = 0;
    }
}

if (tShot++ == 240)
{
    tShot = 0;
    var pp = scr46_RandomPlayer();
    
    if (verify(pp))
    {
        if (verify(o46_Mas))
            scrSfx(o46_Mas.soundConductorShotA, 45);
        
        var bul = instance_create(x - 32, yy, o46_eBulletA);
        bul.direction = round(point_direction(x, yy, pp.x, pp.y) / 10) * 10;
        bul.direction = clamp(bul.direction, 130, 230);
    }
}

sine += 2;

if (sine > 360)
    sine -= 360;

ySine += (dsin(sine) * 0.3);

if (!warp)
{
    if (tWarp++ == 120)
    {
        tWarp = 0;
        warp = true;
        xPos = scrChoose(-1, 0);
        yPos = scrChoose(-1, 0, 1);
        
        while (yPos == yPosPrev)
            yPos = scrChoose(-1, 0, 1);
        
        yPosPrev = yPos;
        xWarp = xStart + (xPos * 32);
        yWarp = yStart + (yPos * 32);
    }
}
else if (point_distance(x, yy, xWarp, yWarp) > 2)
{
    x += ((xWarp - x) * 0.2);
    yy += ((yWarp - yy) * 0.2);
}
else
{
    x = xWarp;
    yy = yWarp;
    warp = false;
}

fake.x = x;
fake.y = yy + ySine;

if (bonusTimer > 0)
    bonusTimer--;

if (tDraw > 0)
    tDraw--;
