var _xview = camera_get_view_x(view_get_camera(0));

if (x < (_xview - 384) || x > (_xview + 768))
{
    visible = false;
    exit;
}
else
{
    visible = true;
}

if (hurtTimer)
    hurtTimer--;

var player = collision_rectangle(bbox_left - 1, bbox_top - 1, bbox_right + 1, bbox_bottom, o29_Player, 0, 1);

if (player != -4)
{
    if (player.onFire)
        onFire = true;
}

if (onFire && burnCounter == 20)
{
    var blockUp = collision_rectangle(bbox_left, bbox_top - 1, bbox_right, bbox_bottom, o29_WoodenCrate, false, true);
    
    if (instance_exists(blockUp))
        blockUp.onFire = true;
    
    var blockDown = collision_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom + 1, o29_WoodenCrate, false, true);
    
    if (instance_exists(blockDown))
        blockDown.onFire = true;
    
    var blockLeft = collision_rectangle(bbox_left - 1, bbox_top, bbox_right, bbox_bottom, o29_WoodenCrate, false, true);
    
    if (instance_exists(blockLeft))
        blockLeft.onFire = true;
    
    var blockRight = collision_rectangle(bbox_left, bbox_top, bbox_right + 1, bbox_bottom, o29_WoodenCrate, false, true);
    
    if (instance_exists(blockRight))
        blockRight.onFire = true;
}

if (!onFire && instance_place(x, y, o29__Fire) && !instance_place(x, y, o29__Water))
{
    with (o29_Game)
        scrSfx(soundCatchFire, 40, false, false);
    
    onFire = true;
    burnCounter = 0;
}

if (onFire && instance_place(x, y, o29__Water))
{
    onFire = false;
    burnCounter = 0;
    
    with (o29_FlameFX)
    {
        if (owner == other.id)
            instance_destroy();
    }
}

if (onFire)
{
    burnCounter++;
    
    if ((burnCounter % 5) == 0)
    {
        var xOffset = scrIRandomRange(bbox_left - x, bboxRight() - x);
        var yOffset = scrIRandomRange(bbox_top - y - 2, bboxBottom() - y - 2);
        var flame = instance_create(x + xOffset, y + yOffset, o29_FlameFX);
        
        if (instance_exists(flame))
        {
            flame.owner = id;
            flame.xOffset = xOffset;
            flame.yOffset = yOffset;
        }
    }
    
    if (burnCounter >= 60)
    {
        scr29_Explode(s29_WoodPart);
        instance_destroy();
        exit;
    }
}

var explode = instance_place(x, y, o29__ExplosionBig);

if (explode && !hurtTimer)
{
    if (explode.madeByPlayer)
        hp--;
    else
        hp -= 2;
    
    hurtTimer = 24;
    
    if (hp <= 0)
    {
        scr29_Explode(s29_WoodPart);
        instance_destroy();
        exit;
    }
}

if (hp <= 1)
    image_index = 1;
