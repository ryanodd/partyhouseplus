function scr07_BossXCutscene()
{
    if (!instance_exists(oDCut) && intro == 0 && abs(x - o07_Player.x) < (o07__Game.screenWidth * 2))
    {
        o07_Player.faceLeft = false;
        o07__Game.tileFlicker = 60;
        o07__Game.areaWidth = o07__Game.screenWidth;
        o07__Game.alarm[2] = 1;
        instance_activate_object(o07_eBossX_MeatWall);
        
        with (o07_eBossX_MeatWall)
        {
            active = true;
            
            if (x < o07_eBossX_Phase1.x)
                o07__Game.areaX = x - 32;
            
            visible = false;
        }
        
        with (o07_DoorIn)
            instance_destroy();
        
        intro = 1;
    }
    else if (!instance_exists(oDCut) && intro == 1)
    {
        if (verify(oGame))
        {
            instance_activate_object(o07_eBossX_MeatWall);
            
            with (o07_eBossX_MeatWall)
                visible = true;
            
            intro = 2;
            visible = true;
            
            with (o07_Player)
                visible = true;
            
            intro = 2;
            moveCount = 60;
        }
    }
}

function scr07_BossXRoom()
{
    static _room = 
    {
        room_x1: 3072,
        room_x2: 3456,
        left_wall_x: 0,
        right_wall_x: 0,
        leftLimit: 2688,
        rightLimit: 3840,
        width: 384,
        move_dir: 0,
        move_count: 0,
        move_time: 0,
        growing: false,
        
        reset: function()
        {
            width = 384;
            room_x1 = 3072;
            room_x2 = 3456;
            left_wall_x = 0;
            right_wall_x = 0;
            leftLimit = 2688;
            rightLimit = 3840;
            move_dir = 0;
            move_count = 0;
            move_time = 0;
            growing = false;
            var _roompos = self;
            
            with (o07_eBossX_MeatWall)
            {
                if (leftWall)
                    x = _roompos.room_x1 + _roompos.left_wall_x + 32;
                else
                    x = _roompos.room_x2 - _roompos.right_wall_x - 64;
            }
        },
        
        stop: function()
        {
            move_time = 60;
            move_dir = 0;
            move_count = 0;
        },
        
        set_shift: function(arg0, arg1)
        {
            move_time = 0;
            move_dir = arg0;
            move_count = arg1;
        },
        
        shift_room: function(arg0)
        {
            var _x1_prev = room_x1;
            var _roompos = self;
            var _looped = false;
            room_x1 += (move_dir * 16);
            room_x2 += (move_dir * 16);
            
            if (room_x1 < leftLimit)
                reposition_room(rightLimit - width);
            else if (room_x2 > rightLimit)
                reposition_room(leftLimit);
            
            o07__Game.areaX = room_x1;
            o07__Game.areaWidth = width;
            
            with (o07_Player)
                respawnPosX = round(mean(_roompos.room_x1, _roompos.room_x2));
        },
        
        reposition_room: function(arg0)
        {
            var _x1_prev = room_x1;
            var _roompos = self;
            room_x1 = arg0;
            room_x2 = room_x1 + width;
            o07__Game.areaX = room_x1;
            o07__Game.areaWidth = width;
            
            with (o07_eBossX_Phase1)
                x = _roompos.room_x1 + (x - _x1_prev);
            
            with (o07_eBossX_Phase2)
                x = _roompos.room_x1 + (x - _x1_prev);
            
            with (o07_eBossX_Phase3)
                x = _roompos.room_x1 + (x - _x1_prev);
            
            with (o07_Player)
                x = _roompos.room_x1 + (x - _x1_prev);
            
            with (o07_pShot)
                x = _roompos.room_x1 + (x - _x1_prev);
            
            with (o07_eBossX_MeatWall)
                x = _roompos.room_x1 + (x - _x1_prev);
            
            with (o07__EnemyShot)
                x = _roompos.room_x1 + (x - _x1_prev);
            
            return self;
        },
        
        shift_wall: function(arg0, arg1)
        {
            var _roompos = self;
            move_time = 120;
            
            switch (arg0)
            {
                case 0:
                    switch (arg1)
                    {
                        case "in":
                            if (left_wall_x < (width * 0.5))
                                left_wall_x += 16;
                            
                            break;
                        
                        case "out":
                            if (left_wall_x > 0)
                                left_wall_x -= 16;
                            
                            break;
                    }
                    
                    break;
                
                case 1:
                    switch (arg1)
                    {
                        case "in":
                            if (right_wall_x < (width * 0.5))
                                right_wall_x += 16;
                            
                            break;
                        
                        case "out":
                            if (right_wall_x > 0)
                                right_wall_x -= 16;
                            
                            break;
                    }
                    
                    break;
            }
            
            return self;
        },
        
        grow_room: function()
        {
            move_time = 5;
            room_x1 = max(room_x1 - 16, leftLimit);
            room_x2 = min(room_x2 + 16, rightLimit);
            width = abs(room_x2 - room_x1);
            
            if (width >= 864)
            {
                growing = false;
                leftLimit = room_x1;
                rightLimit = room_x2;
            }
            
            o07__Game.areaX = room_x1;
            o07__Game.areaWidth = width;
            return self;
        },
        
        update: function()
        {
            var _roompos = self;
            var _changewalls = true;
            
            if (instance_exists(oTextBox))
            {
                stop();
                
                with (o07_eBossX_Phase3)
                {
                    if (state <= 0)
                    {
                        _roompos.growing = true;
                        _changewalls = false;
                    }
                }
            }
            
            if (max(move_time--, 0) == 0)
            {
                if (move_dir != 0)
                {
                    shift_room(move_dir);
                    move_time = 10;
                    
                    if (max(move_count--, 0) == 0)
                        move_dir = 0;
                }
                else
                {
                    shift_wall(0, "out");
                    shift_wall(1, "out");
                    
                    if (instance_exists(o07_eBossX_Phase3))
                        grow_room();
                }
            }
            
            if (_changewalls)
            {
                with (o07_eBossX_MeatWall)
                {
                    if (leftWall)
                        x = _roompos.room_x1 + _roompos.left_wall_x + 32;
                    else
                        x = _roompos.room_x2 - _roompos.right_wall_x - 64;
                }
            }
            
            center_respawn();
            o07__Game.areaX = room_x1;
            o07__Game.areaWidth = width;
            return self;
        },
        
        center_respawn: function()
        {
            var _roompos = self;
            
            with (o07_Player)
            {
                respawnPosX = round(mean(_roompos.room_x1 + _roompos.left_wall_x + 32, _roompos.room_x2 - _roompos.right_wall_x - 32));
                var _flip = flip;
                
                with (o07_eBossX_Phase1)
                {
                    _flip = !flip;
                    xstart = other.respawnPosX;
                }
                
                with (o07_eBossX_Phase2)
                {
                    _flip = !flip;
                    xstart = other.respawnPosX;
                }
                
                with (o07_eBossX_Phase3)
                {
                    _flip = !flip;
                    xstart = other.respawnPosX;
                }
                
                var _y = round(mean(o07__Game.areaY, o07__Game.areaY + o07__Game.areaHeight));
                respawnPosFlip = _flip;
                
                if (_flip)
                {
                    repeat (o07__Game.screenHeight)
                    {
                        if (!position_meeting(respawnPosX, _y - 16, obj_floor))
                            _y--;
                        else
                            break;
                    }
                    
                    respawnPosY = _y;
                }
                else
                {
                    repeat (o07__Game.screenHeight)
                    {
                        if (!position_meeting(respawnPosX, _y + 16, obj_floor))
                            _y++;
                        else
                            break;
                    }
                    
                    respawnPosY = _y;
                }
            }
            
            return self;
        },
        
        draw: function()
        {
            draw_set_color(c_red);
            draw_line(room_x1 + left_wall_x + 64, 0, room_x1 + left_wall_x + 64, room_height);
            draw_line(room_x2 - right_wall_x - 64, 0, room_x2 - right_wall_x - 64, room_height);
            draw_set_color(c_yellow);
            draw_line_width(room_x1, 0, room_x1, room_height, 5);
            draw_line_width(room_x2, 0, room_x2, room_height, 5);
            draw_set_color(c_lime);
            draw_line(mean(room_x1, room_x2), 0, mean(room_x1, room_x2), room_height);
            draw_set_color(c_fuchsia);
            
            with (o07_Player)
                draw_circle(respawnPosX, respawnPosY, 4, true);
        }
    };
    
    return _room;
}
