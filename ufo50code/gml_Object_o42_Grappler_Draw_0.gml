if (specialMelee && grappleAngle < 150 && grappleAngle > 30 && meleeTime > 2)
{
    var prevX = round(grappleX - (hookLength * dcos(grappleAngle - (10 * swingDirection))) - gDeltaX);
    var prevY = round((grappleY + (hookLength * dsin(grappleAngle - (10 * swingDirection)))) - gDeltaY);
    scrSpriteColored(sprite_index, image_index, prevX, prevY, faceDirection, 1, 16777215);
    prevX = round(grappleX - (hookLength * dcos(grappleAngle - (5 * swingDirection))) - gDeltaX);
    prevY = round((grappleY + (hookLength * dsin(grappleAngle - (5 * swingDirection)))) - gDeltaY);
    scrSpriteColored(sprite_index, image_index, prevX, prevY, faceDirection, 1, 16777215);
}

event_inherited();

if (grappleState >= 1 || specialMeleeBlocked)
{
    var gImgOffset = 0;
    
    if (sprite_index == s42_GrapplerAlt)
        gImgOffset = 3;
    
    var gImg = 0;
    
    if (grappleAngle < 75)
        gImg = 1;
    else if (grappleAngle > 105)
        gImg = 2;
    
    var grapAngle = point_direction(x + gDeltaX, y + gDeltaY, grappleX, grappleY);
    var grapLength = point_distance(x + gDeltaX, y + gDeltaY, grappleX, grappleY);
    var chainCount = grapLength * 0.1;
    chainCount = lerp(chainCount, 8, 0.25);
    chainCount = max(floor(chainCount), 2);
    var chainPart = grapLength / chainCount;
    
    for (var i = 0; i < chainCount; i++)
    {
        var gChainX = x + gDeltaX + lengthdir_x(chainPart * i, grapAngle) + 1;
        var gChainY = y + gDeltaY + lengthdir_y(chainPart * i, grapAngle);
        draw_sprite(s42_GrappleBeam, gImg + gImgOffset, round(gChainX), round(gChainY));
    }
    
    if (grappleAngle == 90)
        draw_sprite(s42_GrappleHook, 0 + gImgOffset, round(grappleX) + 1, round(grappleY));
    else if (grappleAngle <= 90)
        draw_sprite(s42_GrappleHook, 2 + gImgOffset, round(grappleX) + 1, round(grappleY));
    else if (grappleAngle >= 90)
        draw_sprite(s42_GrappleHook, 1 + gImgOffset, round(grappleX) + 1, round(grappleY));
}
