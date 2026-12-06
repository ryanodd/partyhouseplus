var enemy = collision_line(x - 32, y, x + 32, y, oEnemy, 0, 1);

if (enemy)
{
    var ccount = instance_number(oEnemy);
    
    for (i = 0; i < ccount; i++)
        ccollision[i] = instance_find(oEnemy, i);
    
    for (i = 0; i < ccount; i++)
    {
        if (collision_line(x - 32, y, x + 32, y, ccollision[i], 0, 1))
        {
            if (ccollision[i].groundType)
            {
                var flip = instance_create(ccollision[i].x, ccollision[i].y, o11_eFlipped);
                flip.dad = ccollision[i].object_index;
                flip.sprite_index = ccollision[i].flipImg;
                flip.mask_index = ccollision[i].mask_index;
                flip.awakenState = ccollision[i].awakenState;
                flip.awakenImg = ccollision[i].awakenImg;
                
                if (x < ccollision[i].x)
                {
                    flip.xsp = 1/3;
                    flip.face = 1;
                }
                else
                {
                    flip.xsp = -0.3333333333333333;
                    flip.face = -1;
                }
                
                with (ccollision[i])
                    instance_destroy();
            }
            else if (ccollision[i].object_index == o11_eBoulder)
            {
                with (ccollision[i])
                {
                    if (state == 0)
                    {
                        xsp = 0;
                        ysp = -1.5 + (type * 0.75);
                        state = 1;
                    }
                }
            }
        }
    }
}

var oplayer = collision_line(x - 32, y, x + 32, y, oPlayer, 0, 1);

if (oplayer)
{
    if (oplayer.state == 0)
    {
        with (oplayer)
        {
            xspeed = 0;
            yspeed = -SHOCK_YSPEED;
            sprite_index = sJump[skin];
            image_index = 0;
            image_speed = 0;
            stomped = true;
            state = 2;
        }
    }
}

var _yview = camera_get_view_y(view_get_camera(0));
var bgElement = collision_rectangle(x - 80, _yview, x + 80, _yview + 216, o11__bgElement, 0, 1);

if (bgElement)
{
    var ccount = instance_number(o11__bgElement);
    
    for (i = 0; i < ccount; i++)
        ccollision[i] = instance_find(o11__bgElement, i);
    
    for (i = 0; i < ccount; i++)
    {
        if (collision_rectangle(x - 80, _yview, x + 80, _yview + 216, ccollision[i], 0, 1))
        {
            with (ccollision[i])
            {
                if (trigger == 0)
                    trigger = 1;
            }
        }
    }
}
