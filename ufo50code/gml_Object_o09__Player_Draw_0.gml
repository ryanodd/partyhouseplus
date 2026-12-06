img = animStart + animFrame;

if (chargeBlink)
{
}
else if (!blinkToggle)
{
    if (faceLeft)
        draw_sprite_ext(sprite_index, img, floor(x), floor(y - z), -image_xscale, image_yscale, image_angle, image_blend, image_alpha);
    else
        draw_sprite_ext(sprite_index, img, floor(x), floor(y - z), image_xscale, image_yscale, image_angle, image_blend, image_alpha);
}

if (carrying && animState != UnknownEnum.Value_9)
    draw_sprite(s09_iTrashCan, 0, floor(x), floor(y - 44));

if (hasWeapon && animState != UnknownEnum.Value_9 && animState != UnknownEnum.Value_12)
{
    if (animState == UnknownEnum.Value_10)
    {
        var carryItemSprite;
        
        if (itemType == ITEM_LEG)
            carryItemSprite = s09_iLeg;
        else if (itemType == ITEM_PLANK)
            carryItemSprite = s09_iPlank;
        else if (itemType == ITEM_CHAIN)
            carryItemSprite = s09_iChain;
        else if (itemType == ITEM_CHAINSAW)
            carryItemSprite = s09_iChainsaw;
        else if (itemType == ITEM_SHOTGUN)
            carryItemSprite = s09_iShotgun;
        else
            carryItemSprite = s09_iPipe;
        
        var _y = floor(y - 20);
        
        if (animFrame < 1)
        {
            if (faceLeft)
                draw_sprite(carryItemSprite, 3, floor(x + 32), _y);
            else
                draw_sprite(carryItemSprite, 2, floor(x - 32), _y);
        }
        else if (animFrame < 2)
        {
            if (faceLeft)
                draw_sprite(carryItemSprite, 2, floor(x - 32), _y);
            else
                draw_sprite(carryItemSprite, 3, floor(x + 32), _y);
        }
        else if (animFrame < 3)
        {
            if (faceLeft)
                draw_sprite(carryItemSprite, 5, floor(x + 24), _y);
            else
                draw_sprite(carryItemSprite, 4, floor(x - 24), _y);
        }
    }
    else
    {
        ty = 0;
        
        if (itemType == ITEM_MOLOTOV)
        {
            spr = s09_iMolotovHold;
        }
        else if (itemType == ITEM_LEG)
        {
            spr = s09_iLeg;
        }
        else if (itemType == ITEM_HEAD)
        {
            spr = s09_iHeadHold;
            ty = 8;
        }
        else if (itemType == ITEM_KNIFE)
        {
            spr = s09_iKnifeHold;
        }
        else if (itemType == ITEM_PLANK)
        {
            spr = s09_iPlank;
        }
        else if (itemType == ITEM_CHAIN)
        {
            spr = s09_iChain;
        }
        else if (itemType == ITEM_CHAINSAW)
        {
            spr = s09_iChainsaw;
        }
        else if (itemType == ITEM_SHOTGUN)
        {
            spr = s09_iShotgun;
        }
        else
        {
            spr = s09_iPipe;
        }
        
        if (animState == UnknownEnum.Value_19)
        {
            if (animFrame == 0)
            {
                if (faceLeft)
                    draw_sprite_ext(spr, 1, (x + 16) - 10, (y - 34) + ty, -1, 1, image_angle, image_blend, image_alpha);
                else
                    draw_sprite_ext(spr, 1, (x - 16) + 10, (y - 34) + ty, 1, 1, image_angle, image_blend, image_alpha);
            }
            else if (animFrame == 1)
            {
                if (faceLeft)
                    draw_sprite_ext(spr, 1, (x + 10) - 10, (y - 34) + ty, -1, 1, image_angle, image_blend, image_alpha);
                else
                    draw_sprite_ext(spr, 1, (x - 10) + 10, (y - 34) + ty, 1, 1, image_angle, image_blend, image_alpha);
            }
            else if (animFrame == 2)
            {
                if (faceLeft)
                    draw_sprite_ext(spr, 1, x - 10, (y - 34) + ty, -1, 1, image_angle, image_blend, image_alpha);
                else
                    draw_sprite_ext(spr, 1, x + 10, (y - 34) + ty, 1, 1, image_angle, image_blend, image_alpha);
            }
            else if (animFrame == 3)
            {
                if (faceLeft)
                    draw_sprite_ext(spr, 1, (x + 10) - 10, (y - 34) + ty, -1, 1, image_angle, image_blend, image_alpha);
                else
                    draw_sprite_ext(spr, 1, (x - 10) + 10, (y - 34) + ty, 1, 1, image_angle, image_blend, image_alpha);
            }
        }
        else if (itemType == ITEM_SHOTGUN && !isMoving())
        {
        }
        else if (faceLeft)
        {
            draw_sprite_ext(spr, 1, x + 6, (y - 34) + ty, -1, 1, image_angle, image_blend, image_alpha);
        }
        else
        {
            draw_sprite_ext(spr, 1, x - 6, (y - 34) + ty, 1, 1, image_angle, image_blend, image_alpha);
        }
    }
}

if (!instance_exists(o09__Game))
    exit;

if (o09__Game.debugOn)
{
    draw_text(x, y, "ITEM: " + string(itemType) + "(" + string(itemHP) + ")");
    draw_text(x, y + 8, "ANIM: " + string(animFrame) + "," + string(animSpeed) + "," + string(alarm[0]));
}

enum UnknownEnum
{
    Value_9 = 9,
    Value_10,
    Value_12 = 12,
    Value_19 = 19
}
