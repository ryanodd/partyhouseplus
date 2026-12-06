function scr07_DefineAreas(arg0)
{
    switch (arg0)
    {
        case rm07_GravGuns:
            areaGrid = ds_grid_create(11, 11);
            ds_grid_set_region(areaGrid, 0, 0, 11, 11, -1);
            var _t;
            _t[0] = 0;
            _t[1] = 3;
            tileSet[0] = _t;
            var _n = 0;
            scr07_AddArea(21, 0, 0, 1, 1, 0);
            scr07_AddArea(19, 0, 1, 1, 3, 0);
            scr07_AddArea(126, 0, 4, 1, 3, 0);
            scr07_AddArea(23, 0, 7, 1, 3, 0);
            scr07_AddArea(20, 1, 0, 1, 3, 0);
            scr07_AddArea(18, 1, 3, 1, 3, 0);
            scr07_AddArea(22, 1, 6, 1, 3, 0);
            scr07_AddArea(24, 1, 9, 1, 1, 0);
            scr07_AddArea(29, 2, 0, 1, 3, 6);
            scr07_AddArea(0, 2, 4, 4, 1, 0);
            scr07_AddArea(12, 2, 5, 1, 5, 6);
            scr07_AddArea(25, 2, 3, 3, 1, 4);
            scr07_AddArea(30, 3, 0, 1, 1, 6);
            scr07_AddArea(28, 3, 1, 1, 2, 4);
            scr07_AddArea(13, 3, 5, 1, 3, 6);
            scr07_AddArea(17, 3, 8, 2, 1, 0);
            scr07_AddArea(11, 3, 9, 3, 1, 1);
            scr07_AddArea(27, 4, 0, 1, 3, 4);
            scr07_AddArea(14, 4, 5, 1, 3, 6);
            scr07_AddArea(26, 5, 0, 1, 4, 4);
            scr07_AddArea(15, 5, 5, 1, 1, 6);
            scr07_AddArea(16, 5, 6, 1, 3, 1);
            scr07_AddArea(1, 6, 0, 1, 9, 0);
            scr07_AddArea(10, 6, 9, 1, 1, 1);
            scr07_AddArea(5, 7, 0, 2, 1, 1);
            scr07_AddArea(2, 7, 1, 1, 2, 6);
            scr07_AddArea(127, 7, 3, 2, 3, 6);
            scr07_AddArea(6, 7, 6, 2, 1, 6);
            scr07_AddArea(9, 7, 7, 1, 3, 0);
            scr07_AddArea(3, 8, 1, 1, 2, 6);
            scr07_AddArea(7, 8, 7, 1, 3, 0);
            scr07_AddArea(4, 9, 0, 1, 9, 0);
            scr07_AddArea(8, 9, 9, 1, 1, 6);
            scr07_AddArea(1000, 0, 10, 1, 1, 1);
            scr07_AddArea(1001, 1, 10, 1, 1, 1);
            scr07_AddArea(1002, 2, 10, 1, 1, 1);
            scr07_AddArea(5000, 6, 10, 2, 1, 9);
            break;
        
        case rm07_GravGuns2:
            areaGrid = ds_grid_create(11, 11);
            ds_grid_set_region(areaGrid, 0, 0, 11, 11, -1);
            var _t;
            _t[0] = 0;
            _t[1] = 3;
            tileSet[0] = _t;
            var _n = 31;
            scr07_AddArea(31, 0, 0, 1, 2, 7);
            scr07_AddArea(32, 0, 2, 1, 2, 7);
            scr07_AddArea(33, 0, 4, 1, 6, 3);
            scr07_AddArea(34, 1, 0, 1, 1, 7);
            scr07_AddArea(35, 1, 1, 1, 2, 7);
            scr07_AddArea(36, 1, 3, 3, 1, 7);
            scr07_AddArea(37, 1, 4, 1, 1, 3);
            scr07_AddArea(38, 1, 5, 1, 4, 8);
            scr07_AddArea(39, 1, 9, 3, 1, 3);
            scr07_AddArea(40, 2, 0, 1, 3, 7);
            scr07_AddArea(41, 2, 4, 1, 2, 7);
            scr07_AddArea(42, 2, 6, 1, 2, 8);
            scr07_AddArea(43, 2, 8, 1, 1, 8);
            scr07_AddArea(44, 3, 0, 2, 2, 7);
            scr07_AddArea(45, 3, 2, 1, 1, 7);
            scr07_AddArea(46, 3, 4, 1, 2, 7);
            scr07_AddArea(47, 3, 6, 1, 1, 8);
            scr07_AddArea(48, 3, 7, 1, 2, 8);
            scr07_AddArea(49, 4, 2, 1, 2, 7);
            scr07_AddArea(50, 4, 4, 1, 1, 7);
            scr07_AddArea(51, 4, 5, 1, 1, 7);
            scr07_AddArea(52, 4, 6, 1, 4, 2);
            scr07_AddArea(53, 5, 0, 1, 6, 7);
            scr07_AddArea(54, 5, 6, 1, 4, 2);
            scr07_AddArea(55, 6, 0, 1, 6, 2);
            scr07_AddArea(56, 6, 6, 2, 1, 2);
            scr07_AddArea(57, 6, 7, 2, 2, 8);
            scr07_AddArea(58, 6, 9, 3, 1, 3);
            scr07_AddArea(59, 7, 0, 2, 1, 2);
            scr07_AddArea(60, 7, 1, 1, 5, 2);
            scr07_AddArea(61, 8, 1, 2, 1, 2);
            scr07_AddArea(62, 8, 2, 1, 4, 2);
            scr07_AddArea(63, 8, 6, 1, 2, 2);
            scr07_AddArea(64, 8, 8, 1, 1, 8);
            scr07_AddArea(65, 9, 0, 1, 1, 2);
            scr07_AddArea(66, 9, 2, 1, 5, 2);
            scr07_AddArea(67, 9, 7, 1, 3, 2);
            scr07_AddArea(2000, 0, 10, 1, 1, 3);
            scr07_AddArea(2001, 1, 10, 1, 1, 3);
            scr07_AddArea(2002, 2, 10, 1, 1, 3);
            break;
        
        case rm07_GravGuns3:
            areaGrid = ds_grid_create(11, 11);
            ds_grid_set_region(areaGrid, 0, 0, 11, 11, -1);
            var _t;
            _t[0] = 0;
            _t[1] = 3;
            tileSet[0] = _t;
            var _n = 68;
            scr07_AddArea(68, 0, 0, 1, 2, 10);
            scr07_AddArea(69, 0, 2, 1, 3, 9);
            scr07_AddArea(70, 0, 5, 1, 2, 9);
            scr07_AddArea(71, 0, 7, 1, 3, 9);
            scr07_AddArea(72, 1, 0, 3, 1, 10);
            scr07_AddArea(73, 1, 1, 2, 1, 10);
            scr07_AddArea(74, 1, 2, 2, 1, 9);
            scr07_AddArea(75, 1, 3, 1, 3, 9);
            scr07_AddArea(76, 1, 6, 4, 1, 9);
            scr07_AddArea(77, 1, 7, 3, 1, 9);
            scr07_AddArea(78, 1, 8, 1, 1, 9);
            scr07_AddArea(79, 1, 9, 2, 1, 9);
            scr07_AddArea(80, 2, 3, 1, 2, 9);
            scr07_AddArea(81, 2, 5, 1, 1, 9);
            scr07_AddArea(82, 2, 8, 1, 1, 9);
            scr07_AddArea(83, 3, 1, 1, 2, 10);
            scr07_AddArea(84, 3, 3, 1, 2, 10);
            scr07_AddArea(85, 3, 5, 2, 1, 10);
            scr07_AddArea(86, 3, 8, 1, 2, 9);
            scr07_AddArea(87, 4, 0, 1, 5, 10);
            scr07_AddArea(88, 4, 7, 1, 2, 9);
            scr07_AddArea(89, 4, 9, 3, 1, 9);
            scr07_AddArea(90, 5, 0, 1, 3, 4);
            scr07_AddArea(124, 5, 3, 1, 3, 4);
            scr07_AddArea(91, 5, 6, 1, 3, 4);
            scr07_AddArea(92, 6, 0, 3, 1, 4);
            scr07_AddArea(93, 6, 1, 1, 2, 4);
            scr07_AddArea(94, 6, 3, 1, 3, 4);
            scr07_AddArea(95, 6, 6, 1, 1, 4);
            scr07_AddArea(96, 6, 7, 1, 1, 4);
            scr07_AddArea(97, 6, 8, 2, 1, 9);
            scr07_AddArea(98, 7, 1, 2, 1, 4);
            scr07_AddArea(99, 7, 2, 1, 2, 4);
            scr07_AddArea(100, 7, 4, 1, 2, 4);
            scr07_AddArea(101, 7, 6, 1, 2, 4);
            scr07_AddArea(102, 7, 9, 2, 1, 9);
            scr07_AddArea(103, 8, 2, 1, 1, 4);
            scr07_AddArea(104, 8, 3, 1, 1, 4);
            scr07_AddArea(105, 8, 4, 1, 1, 9);
            scr07_AddArea(106, 8, 5, 1, 2, 9);
            scr07_AddArea(107, 8, 7, 1, 2, 9);
            scr07_AddArea(108, 9, 0, 1, 1, 4);
            scr07_AddArea(109, 9, 1, 1, 3, 9);
            scr07_AddArea(110, 9, 4, 1, 2, 9);
            scr07_AddArea(111, 9, 6, 1, 2, 9);
            scr07_AddArea(112, 9, 8, 1, 2, 9);
            scr07_AddArea(3000, 10, 1, 1, 1, 3);
            scr07_AddArea(3001, 10, 2, 1, 1, 3);
            scr07_AddArea(3002, 10, 3, 1, 1, 3);
            scr07_AddArea(3003, 10, 4, 1, 1, 3);
            break;
        
        case rm07_GravGuns4:
            areaGrid = ds_grid_create(10, 4);
            ds_grid_set_region(areaGrid, 0, 0, 10, 4, -1);
            var _t;
            _t[0] = 0;
            _t[1] = 3;
            tileSet[0] = _t;
            var _n = 113;
            scr07_AddArea(113, 0, 3, 1, 1, 11);
            scr07_AddArea(122, 1, 3, 1, 1, 11);
            scr07_AddArea(123, 1, 2, 1, 1, 11);
            scr07_AddArea(114, 1, 1, 1, 1, 11);
            scr07_AddArea(115, 2, 0, 1, 2, 11);
            scr07_AddArea(121, 3, 0, 1, 2, 11);
            scr07_AddArea(116, 4, 0, 1, 2, 11);
            scr07_AddArea(125, 4, 2, 1, 1, 11);
            scr07_AddArea(117, 5, 2, 1, 1, 11);
            scr07_AddArea(118, 6, 0, 1, 4, 11);
            scr07_AddArea(119, 7, 0, 1, 1, 9);
            scr07_AddArea(220, 5, 0, 1, 1, 11);
            scr07_AddArea(4000, 7, 2, 3, 1, 9);
            break;
    }
    
    if (o07__Game.state != UnknownEnum.Value_3 && o07__Game.state != UnknownEnum.Value_2)
    {
        instance_activate_object(o07__ExitArea);
        instance_activate_object(o07__ExitAreaVertical);
        
        with (o07__ExitArea)
            event_perform(ev_alarm, 0);
        
        with (o07__ExitAreaVertical)
            event_perform(ev_alarm, 0);
    }
}

enum UnknownEnum
{
    Value_2 = 2,
    Value_3
}
