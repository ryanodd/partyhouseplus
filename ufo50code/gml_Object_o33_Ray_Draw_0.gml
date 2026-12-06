if (is_array(path))
{
    var SPACING = 8;
    var loopEnd = array_length(path) - 1;
    var startIndex = 0;
    var startX = initialX;
    var startY = initialY;
    var endIndex = min(loopEnd, firstBounceIndex);
    var endX = true_round(path[endIndex][0]);
    var endY = true_round(path[endIndex][1]);
    var angle = point_direction(startX, startY, endX, endY);
    startX += ((radius + 8) * dcos(angle));
    startY += (-1 * (radius + 8) * dsin(angle));
    var dist = point_distance(startX, startY, endX, endY);
    var numNodes = floor(dist / SPACING);
    numNodes = min(numNodes, 15);
    draw_sprite(s33_Ray, 0, startX, startY);
    
    for (var i = 0; i <= numNodes; i++)
    {
        angle = point_direction(startX, startY, endX, endY);
        var nodeX = round(startX + (SPACING * i * dcos(angle)));
        var nodeY = round(startY + (-SPACING * i * dsin(angle)));
        draw_sprite(s33_Ray, 0, nodeX, nodeY);
    }
    
    if (loopEnd > endIndex && numNodes < 15)
    {
        draw_sprite(s33_Ray, 0, endX, endY);
        startIndex = min(endIndex, loopEnd);
        startX = true_round(path[startIndex][0]);
        startY = true_round(path[startIndex][1]);
        endIndex = loopEnd;
        endX = true_round(path[endIndex][0]);
        endY = true_round(path[endIndex][1]);
        dist = point_distance(startX, startY, endX, endY);
        numNodes = floor(dist / SPACING);
        numNodes = min(numNodes, 5);
        draw_sprite(s33_Ray, 1, startX, startY);
        
        for (var i = 1; i <= numNodes; i++)
        {
            angle = point_direction(startX, startY, endX, endY);
            var nodeX = round(startX + (SPACING * i * dcos(angle)));
            var nodeY = round(startY + (-SPACING * i * dsin(angle)));
            draw_sprite(s33_Ray, 1, nodeX, nodeY);
        }
    }
}
