if (instance_exists(drain))
{
    if ((state == EMPTY || state == EMPTY_BEGIN) && position_meeting(drain.x + 8, drain.bbox_top, o29__Water) && position_meeting(drain.x + 8, bboxBottom(drain), o29__Water))
        draw_sprite(s29_WaterFlow, round(timer / 8) % 4, drain.x, drain.y);
}

if (state == FILL || state == FILL_BEGIN)
{
    if (instance_exists(faucet))
    {
        var flowX = faucet.x;
        var flowY = faucet.y;
        var flowDir = 0;
        var flowStepsCompleted = 0;
        
        do
        {
            var flame = collision_rectangle(flowX, flowY, flowX + 15, flowY + 15, o29_Flame, 0, 1);
            
            with (flame)
            {
                instance_create(x, y, o29_FlameUnlit);
                instance_destroy();
            }
            
            if (!collision_rectangle(flowX, flowY + 16, flowX + 15, flowY + 15 + 16, o29_Block, 0, 1) && !collision_rectangle(flowX, flowY + 16, flowX + 15, flowY + 15 + 16, o29_SmallBlock, 0, 1) && !collision_rectangle(flowX, flowY + 16, flowX + 15, flowY + 15 + 16, o29_BossSmallBlock2, 0, 1) && !collision_rectangle(flowX, flowY + 16, flowX + 15, flowY + 15 + 16, o29_Torch, 0, 1))
                flowDir = 0;
            else
                flowDir = faucetDirection;
            
            if (flowDir == 0)
            {
                draw_sprite(s29_WaterFlow, round(timer / 8) % 4, flowX, flowY);
                flowY += 16;
            }
            else if (flowDir == 1)
            {
                draw_sprite_ext(s29_WaterFlow, round(timer / 8) % 4, flowX, flowY + 16, 1, 1, 90, c_white, 1);
                flowX += 16;
            }
            else if (flowDir == -1)
            {
                draw_sprite_ext(s29_WaterFlow, round(timer / 8) % 4, flowX + 16, flowY, 1, 1, -90, c_white, 1);
                flowX -= 16;
            }
            
            flowStepsCompleted++;
        }
        until (flowY > screenBottom || flowStepsCompleted >= flowStep);
    }
}

var _viewx = camera_get_view_x(view_get_camera(0));

if (bbox_right < (_viewx - 64) || bbox_left > (_viewx + 384 + 64))
    exit;

draw_self();

for (var i = bbox_left; i < (bbox_right - 1); i += 16)
    draw_sprite(s29_WaterTop, 0, i, bbox_top);
