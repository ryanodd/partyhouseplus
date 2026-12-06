var _xview = camera_get_view_x(view_get_camera(0));
var _yview = camera_get_view_y(view_get_camera(0));
draw_set_colour(c_black);
draw_rectangle(_xview, (_yview + 216) - 24, _xview + 384, _yview + 216, false);

if (state == STATE_PLAY && !hideHUD)
{
    scrSetFont(global.fontUFO);
    draw_set_color(c_white);
    draw_text(_xview + 16, (_yview + 216) - 16, areaName);
    var xOffset = 304;
    var _y = (_yview + 216) - 20;
    
    for (var i = 0; i < 3; i++)
    {
        if (inventoryBlink[i])
            inventoryBlink[i]--;
        
        if (verify(o51_Player))
        {
            var _x = _xview + xOffset;
            var _item = o51_Player.saveState[i];
            
            if (_item > 0)
            {
                if ((floor(inventoryBlink[i] / 16) % 2) == 0)
                {
                    if (i == 0 && _item == 1)
                        draw_sprite(s51_Disks, i, _x, _y);
                    
                    if (i == 1 && _item == 1)
                        draw_sprite(s51_InventoryItems, 0, _x, _y);
                    
                    if (i == 1 && _item == 2)
                        draw_sprite(s51_InventoryItems, 1, _x, _y);
                    
                    if (i == 1 && _item == 3)
                        draw_sprite(s51_InventorySlot, 0, _x, _y);
                    
                    if (i == 1 && _item == 4)
                        draw_sprite(s51_InventoryItems, 2, _x, _y);
                    
                    if (i == 1 && _item == 5)
                        draw_sprite(s51_Disks, i, _x, _y);
                    
                    if (i == 2 && _item == 1)
                        draw_sprite(s51_Wallet, i, _x, _y);
                    
                    if (i == 2 && _item == 2)
                        draw_sprite(s51_InventorySlot, 0, _x, _y);
                    
                    if (i == 2 && _item == 3)
                        draw_sprite(s51_Disks, 3, _x, _y);
                    
                    if (i == 2 && _item == 4)
                        draw_sprite(s51_InventorySlot, 0, _x, _y);
                    
                    if (i == 2 && _item == 5)
                        draw_sprite(s51_InventoryItems, 3, _x, _y);
                    
                    if (i == 2 && _item == 6)
                        draw_sprite(s51_InventoryItems, 4, _x, _y);
                    
                    if (i == 2 && _item == 7)
                        draw_sprite(s51_InventorySlot, 0, _x, _y);
                    
                    if (i == 2 && _item == 8)
                        draw_sprite(s51_Disks, i, _x, _y);
                }
            }
            else
            {
                draw_sprite(s51_InventorySlot, 0, _x, _y);
            }
            
            xOffset += 24;
        }
    }
    
    if (drugged > 0)
    {
        draw_set_color(global.palette[drugged - 1]);
        draw_set_alpha(0.3);
        draw_rectangle(_xview, _yview, _xview + 384, _yview + 216, false);
        draw_set_alpha(1);
    }
}

if (state == STATE_PLAY && substate == SUB_ELEVATOR)
{
    scrFillScreen(0);
    draw_set_color(global.palette[8]);
    draw_line(_xview + 192, _yview, _xview + 192, _yview + 216);
    draw_set_color(global.palette[16]);
    draw_line(_xview + 193, _yview, _xview + 193, _yview + 216);
    draw_sprite(s51_Elevator, 0, _xview + 192, elevatorY);
    draw_sprite(s51_Player, 1, (_xview + 192) - 8, elevatorY - 4);
}

if (drugged > 0)
{
    draw_set_color(global.palette[drugged - 1]);
    draw_set_alpha(0.3);
    draw_rectangle(_xview, _yview, _xview + 384, _yview + 216, false);
    draw_set_alpha(1);
}
