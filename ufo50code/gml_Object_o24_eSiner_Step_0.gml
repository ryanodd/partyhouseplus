if (state == 0)
{
    var _xview = camera_get_view_x(view_get_camera(0));
    var _yview = camera_get_view_y(view_get_camera(0));
    
    if (((face == 1 && xx < (_xview - 24)) || (face == -1 && xx < (_xview + 384 + 24))) && y > _yview && y < (_yview + 384))
    {
        x = xx;
        
        if (!init)
        {
            activeState = STATE_ACTIVE;
            
            for (var i = 1; i < 4; i++)
            {
                siner[i] = instance_create(x - (32 * face * i), y, o24_eSiner);
                siner[i].activeState = STATE_ACTIVE;
                siner[i].sine = 90 - (60 * i);
                siner[i].init = true;
                siner[i].face = face;
                siner[i].state = 1;
                siner[i].visible = true;
            }
            
            siner[0] = id;
            
            for (var i = 1; i < 4; i++)
            {
                siner[i].siner[0] = siner[0];
                siner[i].siner[1] = siner[1];
                siner[i].siner[2] = siner[2];
                siner[i].siner[3] = siner[3];
            }
            
            image_index = 0;
            init = true;
            exit;
        }
        
        state = 1;
    }
}
else if (state == 1)
{
    var _xview = camera_get_view_x(view_get_camera(0));
    sine += 4;
    sine = scrWrap(sine, 360);
    ysin = dsin(sine) * 32;
    xx += (face * abs(ysin * 0.05));
    x = ceil(xx);
    y = round(yy + ysin);
    
    if ((face == -1 && x < (_xview - 16)) || (face == 1 && x > (_xview + 384 + 16)))
        instance_destroy();
}
