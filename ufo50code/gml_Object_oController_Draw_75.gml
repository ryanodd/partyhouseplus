if (steam_is_screenshot_requested())
{
    var _file = "screenshots\\" + string(current_year) + string(current_month) + string(current_day) + string(current_hour) + string(current_minute) + string(current_second) + ".png";
    screen_save(_file);
    steam_send_screenshot(_file, window_get_width(), window_get_height());
    global.screenShotNum++;
}
