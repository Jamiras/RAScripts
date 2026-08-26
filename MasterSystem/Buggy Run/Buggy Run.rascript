// Buggy Run
// #ID = 10759
// MD5: db41b17f3268d9076e0928911a2791e0 - Buggy Run (Europe, Brazil) (En).sms

function item_slots() => byte(0x0838)

// $0D42: [8-bit] Course
function course_id() => byte(0x0D42)

function mode() => byte(0xD43)
mode_free_run = 0
mode_vs_com = 1
mode_2p = 2
mode_battle = 3
mode_race = 4

// lap_counter goes to the next lap after finishing
// lap_counter_ex changes to 0x2B when finished
function lap_counter(index) => byte(0x0D45 + index)
function lap_counter_ex(index) => byte(0x0D49 + index)

function time_x0_00_0() => low4(0x0D5F)
function time_0x_00_0() => low4(0x0D60)
function time_00_x0_0() => low4(0x0D62)
function time_00_0x_0() => low4(0x0D63)
function time_00_00_x() => low4(0x0D65)
function time_deciseconds() => time_x0_00_0() * 6000 +
                               time_0x_00_0() * 600 +
                               time_00_x0_0() * 100 +
                               time_00_0x_0() * 10 +
                               time_00_00_x()
                               
function selection_index() => byte(0x0D66)

function best_lap_x_00_0() => low4(0x0D94)
function best_lap_0_x0_0() => low4(0x0D96)
function best_lap_0_0x_0() => low4(0x0D97)
function best_lap_0_00_x() => low4(0x0D99)
function best_lap_deciseconds() => best_lap_x_00_0() * 600 +
                                   best_lap_0_x0_0() * 100 +
                                   best_lap_0_0x_0() * 10 +
                                   best_lap_0_00_x()

// $0DBA: [8-bit] Red CPU character
function vs_opponent() => byte(0x0DBA)
opponents = {
    0: "Paul",
    1: "Patty",
    2: "Fred",
    3: "Kevin",
    4: "David",
    5: "John",
    6: "Sherry",
    7: "Randy",
    8: "Gary",
}

function tournament_points(index) => byte(0x0E24 + index)

function tire_lv4() => bit2(0x0E41)
function engine_lv4() => bit2(0x0E42)
function suspension_lv4() => bit2(0x0E43)
function steering_lv4() => bit2(0x0E44)
function transmision_lv4() => bit2(0x0E45)
function money() => word(0x0E4C) * 100

function tournaments_completed() => byte(0x1F8B)

function password_changed() => any_of(range(0x1FAB, 0x1FB7, 4), a => dword(a) != prev(dword(a)))

function state() => byte(0x1FF2)
state_title = 1
state_race = 2
state_vs_com = 3
state_free_run = 4
state_race_2p = 5
state_battle = 7
state_battle_2p = 8
state_game_over = 0x0D
state_demo_race = 0x0F
state_winner = 0x11
state_demo_overhead = 0x12

courses = {
    0: "00",
    1: "01",
    2: "02",
    3: "03",
    4: "04",
    5: "05",
    6: "06",
    7: "07",
    8: "08",
    9: "09",
   10: "10",
   11: "11",
   12: "12",
   13: "13",
   14: "14",
}

races = {
    0: "Beginner 1",
    1: "Beginner 2",
    2: "Beginner 3",
    3: "Beginner 4",
    4: "Beginner 5",
    5: "Standard 1",
    6: "Standard 2",
    7: "Standard 3",
    8: "Standard 4",
    9: "Standard 5",
   10: "Expert 1",
   11: "Expert 2",
   12: "Expert 3",
   13: "Expert 4",
   14: "Expert 5",    
}

races_2p = {
    0: "Grass 1",
    1: "Grass 2",
    2: "Grass 3",
    3: "Water 1",
    4: "Water 2",
    5: "Water 3",
    6: "Snow 1",
    7: "Snow 2",
    8: "Snow 3",
    9: "Magma 1",
   10: "Magma 2",
   11: "Magma 3",
}

rich_presence_conditional_display(mode() == mode_race, "Racing in {0} | ${1}",
    rich_presence_lookup("Race", course_id(), races),
    rich_presence_value("Money", money())
)

rich_presence_conditional_display(mode() == mode_free_run && state() == state_free_run,
    "Free run in Course {0}",
    rich_presence_lookup("Course", course_id(), courses)
)

rich_presence_conditional_display(state() == state_vs_com, "Racing vs {0} in Course {1}",
    rich_presence_lookup("Character", vs_opponent(), opponents),
    rich_presence_lookup("Course", course_id(), courses)
)

rich_presence_conditional_display(mode() == mode_2p || state() == state_race_2p, 
    "Racing with a friend in {0}",
    rich_presence_lookup("Race2P", course_id(), races_2p)
)

rich_presence_conditional_display(mode() == mode_battle, "Battle Mode")

rich_presence_display("Titles")

// Recommended upgrade path:
// * Lv2 Steering + Lv2 Engine
// * Lv3 Tires
// * Lv3 Engine
// * Lv3 Steering
// * Lv2 Suspension + Lv2 Transmission
// * Lv4 Engine
// * Lv4 Steering
// * Lv4 Tires
// * Lv4 Suspension
// * Lv4 Transmission

achievement("Beginner Champion", "Complete the beginner tournament", 5, type="progression",
    trigger = mode() == mode_race &&
              tournaments_completed() == 1 &&
              password_changed()
)

achievement("Standard Champion", "Complete the standard tournament", 10, type="progression",
    trigger = mode() == mode_race &&
              tournaments_completed() == 2 &&
              password_changed()
)

achievement("Expert Champion", "Complete the expert tournament", 25, type="win_condition",
    trigger = mode() == mode_race &&
              once(tournaments_completed() == 2) &&
              repeated(30, tournaments_completed() == 3) &&
              never(tournaments_completed() == 0)
)

achievement("If You Ain't First, You're Last", "Complete a tournament with 35 points", 10,
    trigger = mode() == mode_race &&
              tournament_points(0) == 35
)

achievement("Where the Rubber Meets the Road", "Buy the LV4 tires", 5,
    trigger = mode() == mode_race && tire_lv4() == 1 && prev(tire_lv4()) == 0
)

achievement("Firing on All Cylinders", "Buy the LV4 engine", 5,
    trigger = mode() == mode_race && engine_lv4() == 1 && prev(engine_lv4()) == 0
)

achievement("Absorb the Shock", "Buy the LV4 suspension", 5,
    trigger = mode() == mode_race && suspension_lv4() == 1 && prev(suspension_lv4()) == 0
)

achievement("In the Driver's Seat", "Buy the LV4 steering", 5,
    trigger = mode() == mode_race && steering_lv4() == 1 && prev(steering_lv4()) == 0
)

achievement("Like a Well-Oiled Machine", "Buy the LV4 transmission", 5,
    trigger = mode() == mode_race && transmision_lv4() == 1 && prev(transmision_lv4()) == 0
)

achievement("Armed & Dangerous", "Buy the 6th item slot", 5,
    trigger = mode() == mode_race && item_slots() == 6 && prev(item_slots()) == 5
)

/*
achievement("Walk in the Park", points = 5, badge = "543972",
    description = "Win a vs race against a Class C driver in Course 14",
    trigger = mode() == mode_vs_com &&
              lap_counter(0) > lap_counter(1) &&
              state() == state_winner && 
              course_id() == 14 &&
              vs_opponent() <= 2
)

achievement(
    title = "Gotta Go Fast!", points = 5, badge = "543971",
    description = "Win a vs race against a Class B driver in Course 14",
    trigger = mode() == mode_vs_com &&
              lap_counter(0) > lap_counter(1) &&
              state() == state_winner && 
              course_id() == 14 &&
              vs_opponent() >= 3 && vs_opponent() <= 5
)

achievement(
    title = "Fast & Furious", points = 10, badge = "543970",
    description = "Win a vs race against a Class A driver in Course 14",
    trigger = mode() == mode_vs_com &&
              lap_counter(0) > lap_counter(1) &&
              state() == state_winner && 
              course_id() == 14 &&
              vs_opponent() >= 6
)
*/

function complete_free_run_course(course)
{
    return course_id() == course &&
           state() == state_free_run &&
           selection_index() == 0 &&     // reset for retry menu
           prev(selection_index()) == 3  // "exit" was selected to start the race                          
}

function time_trial_achievement(course, target_deciseconds)
{
    target_sec = target_deciseconds / 10
    target_dec = target_deciseconds % 10
    
    course_str = courses[course]
        
    achievement("Course " + course_str + " Time Trial", points = 5,
                description = "Set a best lap time of " +
                              target_sec + "\"" + target_dec + " or below in Course " +
                              course_str + " in free run mode",
                badge = "" + (543983 + course),
                trigger = complete_free_run_course(course) &&
                          best_lap_deciseconds() <= target_deciseconds
    )
}

// capture at least 15 times and use the 5th best time as the target

//                         TRGT              MEDN
// 10.7  10.8  10.8  10.8  10.9  11.0  11.0  11.1  11.2  11.3  11.3  11.3  11.5  11.8  11.9
time_trial_achievement(0, 109)

// 14.8  14.9  15.1  15.2  15.2  15.3  15.3  15.4  15.4  15.5  15.7  16.0  16.3  16.3  16.4
time_trial_achievement(1, 152)

// 17.8  18.1  18.1  18.3  18.4  18.4  18.5  18.5  18.6  18.7  18.9  18.9  19.0  19.3  19.5
time_trial_achievement(2, 184)

// 19.2  19.6  19.6  20.0  20.1  20.2  20.2  20.2  20.3  20.3  20.4  20.5  20.6  20.6  20.8 
time_trial_achievement(3, 201)

// 22.9  23.0  23.1  23.2  23.3  23.3  23.3  23.3  23.6  23.8  23.9  24.1  24.5  24.7  24.9
time_trial_achievement(4, 233)

// 21.1  21.3  21.3  21.4  21.5  21.5  21.6  21.6  22.3  22.1  22.2  22.4  22.6  23.2  24.5
time_trial_achievement(5, 215)

// 22.4  23.0  23.4  23.5  23.6  23.7  23.8  23.8  24.0  24.0  24.1  24.1  24.1  24.6  24.6
time_trial_achievement(6, 236)

// 21.1  21.5  21.7  22.0  22.2  22.2  22.4  22.6  22.6  22.6  22.8  22.9  22.9  23.1  23.4
time_trial_achievement(7, 222)

// 15.7  15.8  16.3  16.3  16.3  16.6  16.8  16.8  17.0  17.1  17.3  17.3  17.5  17.8  18.4
time_trial_achievement(8, 163) // inner track is faster!

// 27.3  27.3  27.5  27.5  27.5  27.6  27.6  28.0  28.2  28.2  28.3  28.4  28.4  28.6  29.1
time_trial_achievement(9, 278)

// 26.3  26.5  26.6  26.7  27.0  27.3  27.3  27.4  27.4  27.4  27.4  27.5  27.7  28.0  28.8 
time_trial_achievement(10, 274)

// 24.9  25.1  25.2  25.4  25.5  25.6  25.8  25.9  26.1  26.1  26.2  26.6  26.7  27.1  27.2
time_trial_achievement(11, 256)

// 26.1  26.2  26.3  26.3  26.6  26.7  26.8  26.8  26.8  26.9  27.1  27.1  27.2  28.1  28.5
time_trial_achievement(12, 268)

// 26.1  26.5  26.5  26.5  26.5  26.6  26.6  26.7  26.9  27.1  27.1  27.2  27.3  27.4  28.1
time_trial_achievement(13, 266)

// 28.6  28.8  28.9  29.0  29.1  29.5  29.6  29.6  29.7  29.8  30.0  30.1  30.2  31.0  31.4
time_trial_achievement(14, 291)

/*
achievement("Battle in Fire", "Win a battle", 10, badge = "543979", 
    trigger = mode() == mode_battle &&
              lap_counter(0) == 0 && // in battle mode, a completed map means you've been eliminated
              lap_counter(1) == 1 &&
              lap_counter(2) == 1 &&
              lap_counter(3) == 1
)
*/

function leaderboard_time(course)
{
    course_str = courses[course]

    leaderboard("Course " + course_str + " Fastest Time",
        "Fastest time to complete three laps of course " + course_str,
        start = complete_free_run_course(course),
        submit = always_true(),
        cancel = always_false(),
        value = time_deciseconds() * 10,
        format = "CENTISECS",
        lower_is_better = true
    )
}

for i in range(0,14)
    leaderboard_time(i)
