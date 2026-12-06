if (subState == 0)
{
    subState++;
    visited[pX][pY] = true;
    visitedRecent[pX][pY] = true;
    global.solutionState = false;
    
    for (var h = 0; h <= ATOM_COLS; h++)
    {
        for (var k = 0; k <= ATOM_ROWS; k++)
        {
            if (visitedRecent[h][k])
            {
                var xDist = abs(pX - h);
                var yDist = abs(pY - k);
                var totalDist = xDist + yDist;
                
                if (h != DUNGEON_START_COL)
                {
                    if (totalDist >= RESPAWN_DISTANCE)
                    {
                        visitedRecent[h][k] = false;
                        scr48_BuildAtom(h, k, true);
                    }
                }
                else if (xDist > 0)
                {
                    visitedRecent[h][k] = false;
                    scr48_BuildAtom(h, k, true);
                }
            }
        }
    }
    
    with (o48_Hazard)
        destroy_if_overlapping();
    
    with (o48_Hole)
        initialize();
}

if (subState == 1)
{
    var pilot;
    
    if (verify(o48_Spaceman))
        pilot = o48_Spaceman;
    else
        exit;
    
    if (flashTimer)
        flashTimer--;
    
    for (var r = 0; r < NUM_RESOURCES; r++)
    {
        if ((resTimer % 8) == 0 && resDelta[r] != 0)
            resDelta[r] = approach(resDelta[r], 0, 1);
        
        if (resBlink[r] > 0)
            resBlink[r]--;
    }
    
    if (itemSwitchTimer)
        itemSwitchTimer--;
    
    bootsOn = false;
    translateOn = false;
    
    for (var i = 0; i < NUM_ITEMS_CARRY; i++)
    {
        if (item[i] == ITEM_HAZARD_BOOTS)
            bootsOn = true;
        
        if (item[i] == ITEM_TRANSLATOR)
            translateOn = true;
    }
    
    if (openMessage)
    {
        openMessage = false;
        futureState = STATE_MESSAGE;
        exit;
    }
    
    if (pilot.x > ((pX * ATOM_WIDTH_PIX) + (TILE_DIM * ATOM_WIDTH_TILE) + PEAK_RIGHT))
    {
        futureState = STATE_SCROLL;
        scrollDir = 0;
        exit;
    }
    
    if (pilot.y < ((pY * ATOM_HEIGHT_PIX) - PEAK_TOP))
    {
        futureState = STATE_SCROLL;
        scrollDir = 90;
        exit;
    }
    
    if (pilot.x < ((pX * ATOM_WIDTH_PIX) - PEAK_LEFT))
    {
        futureState = STATE_SCROLL;
        scrollDir = 180;
        exit;
    }
    
    if (pilot.y > ((pY * ATOM_HEIGHT_PIX) + (TILE_DIM * ATOM_HEIGHT_TILE) + PEAK_BOTTOM) && (pX != DUNGEON_START_COL || pY != DUNGEON_END_ROW))
    {
        futureState = STATE_SCROLL;
        scrollDir = 270;
        exit;
    }
    
    var dungeonDoor = collision_rectangle(pilot.bbox_left, pilot.bbox_top - 4, pilot.bbox_right, pilot.bbox_top, o48_Entrance, false, true);
    
    if (verify(dungeonDoor) && pilot.deltaY < 0)
    {
        muteBGM();
        scrSfx(soundTransition, 70);
        futureState = STATE_DUNGEON_ENTER;
        exit;
    }
    
    if (pX == DUNGEON_START_COL && pilot.y > ((DUNGEON_END_ROW * ATOM_HEIGHT_PIX) + ATOM_HEIGHT_PIX + (0.5 * TILE_DIM)) && pilot.deltaY > 0 && verify(o48_Entrance))
    {
        muteBGM();
        scrSfx(soundTransition, 70);
        futureState = STATE_DUNGEON_EXIT;
        exit;
    }
    
    if (hp <= 0)
    {
        muteBGM();
        scrSfx(soundGameOver, 80);
        hp = 0;
        futureState = STATE_MESSAGE;
        endState = END_GAME_OVER;
        scrFX(s48_EnemyDie, 0.3, pilot.x, pilot.y);
        
        with (pilot)
            instance_destroy();
        
        scr48_MessageLocal("game_over", "*");
        
        with (o48__Projectile)
            instance_destroy();
        
        exit;
    }
    
    if (parts >= PARTS_NEEDED && !foundAllParts)
    {
        foundAllParts = true;
        futureState = STATE_MESSAGE;
        scr48_MessageLocal("found_all_parts", PARTS_NEEDED);
        exit;
    }
}
