if (!instance_exists(o29_Game))
    exit;

if (o29_Game.state == o29_Game.STATE_LEVEL_GEN)
    exit;

var obj = instance_place(x, y, oJPlat__Object);

if (obj != -4)
{
    if (obj.elevatorY > 0)
    {
        with (o29_Game)
            scrSfx(soundCrush[scrIRandomRange(0, 4)], 40);
        
        scr29_Explode(s29_BodyPartStone);
        instance_destroy();
        exit;
    }
}

repeat (2)
{
    var spikes = instance_place(x, y + 2, o29_Spikes);
    
    if (spikes != -4)
    {
        if (deltaY > 0)
        {
            with (o29_Game)
                scrSfx(soundCrush[scrIRandomRange(0, 4)], 40);
            
            scr29_Explode(s29_BodyPartStone);
            
            with (spikes)
                instance_destroy();
        }
    }
}

var _xview = camera_get_view_x(view_get_camera(0));

if (x < (_xview - 384) || x > (_xview + 768))
    exit;

scrJPlat_UpdateObject();
scr29_Swim();

if (y >= o29_Game.botY)
{
    instance_destroy();
    exit;
}

var explode = instance_place(x, y, o29__ExplosionBig);

if (explode != -4 && x > _xview)
{
    if (explode.timer < 8)
    {
        scr29_Explode(s29_BodyPartStone);
        instance_destroy();
        exit;
    }
}
