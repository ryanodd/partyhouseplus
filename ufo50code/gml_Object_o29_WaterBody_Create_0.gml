FILL = 0;
EMPTY = 1;
STEADY = 2;
FILL_BEGIN = 3;
EMPTY_BEGIN = 4;
state = STEADY;
waterAmount = image_yscale;
timer = 0;
flowStep = 0;
emptyDelay = 64;
timeActive = 0;
depth = 300;
numTops = 0;

for (var i = bbox_left; i < bboxRight(); i += 16)
{
    top[numTops] = instance_create(i, bbox_top, o29_WaterTop);
    numTops++;
}

screenBottom = scr29_FindLevelBottom(y);
drain = instance_place(x, y, o29_Drain);
faucet = collision_rectangle(bbox_left, screenBottom - 216, bbox_right, bbox_bottom, o29_Faucet, 0, 1);

if (instance_exists(faucet))
{
    if (faucet.object_index == o29_Faucet)
        faucetDirection = 1;
    else
        faucetDirection = -1;
}

numFlowSteps = 0;

if (instance_exists(faucet))
{
    var flowX = faucet.x;
    var flowY = faucet.y;
    var flowDir = 0;
    
    do
    {
        if (!collision_rectangle(flowX, flowY + 16, flowX + 15, flowY + 15 + 16, o29_Block, 0, 1) && !collision_rectangle(flowX, flowY + 16, flowX + 15, flowY + 15 + 16, o29_SmallBlock, 0, 1) && !collision_rectangle(flowX, flowY + 16, flowX + 15, flowY + 15 + 16, o29_BossSmallBlock2, 0, 1) && !collision_rectangle(flowX, flowY + 16, flowX + 15, flowY + 15 + 16, o29_Torch, 0, 1))
        {
            flowDir = 0;
            flowY += 16;
            numFlowSteps++;
        }
        else
        {
            flowDir = faucetDirection;
            flowX += (faucetDirection * 16);
            numFlowSteps++;
        }
    }
    until (flowY > screenBottom);
}
