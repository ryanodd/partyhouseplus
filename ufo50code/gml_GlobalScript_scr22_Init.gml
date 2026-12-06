function scr22_Init()
{
    scrOpenCurrFile();
    var DEFAULT_SPEED = 0.8;
    global.g22_scoreGoal = scrReadReal("scoregoal", 8);
    global.g22_timeActive = scrReadReal("timeactive", false);
    global.g22_timeLimit = scrReadReal("timelimit", 0);
    global.g22_enforceRules = scrReadReal("enforcerules", true);
    global.g22_speed = scrReadReal("speed", DEFAULT_SPEED);
    global.g22_speedR = 1 / global.g22_speed;
    global.g22_weaponTap = scrReadReal("weaponTap", true);
    scrCloseCurrFile();
}
