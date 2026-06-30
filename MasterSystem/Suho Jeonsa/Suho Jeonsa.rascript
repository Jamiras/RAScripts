// Suho Jeonsa
// #ID = 32662

// https://gamefaqs.gamespot.com/sms/610901-4-pak-all-action/faqs/64894
// - describes powerups and level sequences.

// IMPORTANT: START button freezes the emulator (soft-lock). DO NOT PUSH. "GAME START" is B button.
// Starting on round 11, the bosses shoot two stars instead of one
// Starting on round 21, the bosses shoot three stars.
// Invincible blocks don't appear until level 12
// Level skips are available on rounds 4, 7, 15, and 19

function game_state() => byte(0x0410)
state_in_level = 0
state_open_corp_logo = 1
state_title = 2
state_intro = 3
state_round_start = 4
state_round_end = 5
state_ending = 6
state_game_over = 7

function current_round() => byte(0x0411)

function score_XX0000() => bcd(byte(0x0415))
function score_00XX00() => bcd(byte(0x0416))
function score() => bcd(word_be(0x0415)) * 100

function remaining_lives() => bcd(byte(0x041B))

function in_demo() => byte(0x041F) != 1 // 1 = not in demo

function blocks_remaining() => byte(0x14C7)
function boss_active() => byte(0x108A)
function boss_hp() => byte(0x14D4)
function remaining_continues() => byte(0x1507)

rich_presence_conditional_display(game_state() == state_open_corp_logo || game_state() == state_title, "Titles")
rich_presence_conditional_display(in_demo(), "Demo")

rich_presence_conditional_display(game_state() == state_game_over, "{0} | Round {1} | Game Over",
    rich_presence_value("Score", score(), format="SCORE"),
    rich_presence_value("Round", current_round())
)

rich_presence_display("{0} | Round {1} | {2} Lives, {3} Continues",
    rich_presence_value("Score", score(), format="SCORE"),
    rich_presence_value("Round", current_round()),
    rich_presence_value("Lives", remaining_lives()),
    rich_presence_value("Continues", remaining_continues())
)

function complete_round(level) => !in_demo() && current_round() == level &&
                                  (
                                   (boss_hp() == 0 && prev(boss_hp()) == 1) // boss defeated
                                   ||
                                   (byte(0x1516) == 1 && prev(byte(0x1516)) == 0) // level advance powerup
                                  )

function round_achievement(round, points, title, type="progression") {
    achievement(title, "Complete round " + round, points, type=type, trigger=complete_round(round))
}

round_achievement(2, 2, "Red Dragon")
round_achievement(4, 3, "Harmonic Toothpaste")
round_achievement(6, 5, "Flaming Cake")
round_achievement(8, 5, "Clown Gift")
round_achievement(10, 5, "Bowling Ball Head")
round_achievement(12, 10, "Mummy")
round_achievement(14, 10, "Sludge")
round_achievement(16, 10, "Hoop Alien")
round_achievement(18, 10, "Tomato Islander")
round_achievement(20, 25, "Party Popper")
round_achievement(22, 25, "Pumpkin Imp")
round_achievement(24, 25, "Ghostly Cactus", type="win_condition")

function advance_to_boss() => byte(0x14d2) == 1 && prev(byte(0x14d2)) == 0

achievement("No Skipping Ahead", "Completely clear a round before finishing it", 5,
    !in_demo() &&
    advance_to_boss() &&
    blocks_remaining() == 0
)

function start_boss() => boss_active() == 1 && prev(boss_active()) == 0
function paddle_bounce() => byte(0x1518) != prev(byte(0x1518)) && // bounce off anything
                            byte(0x105C) < 0x16                   // ball X
function ball_lost() => remaining_lives() < prev(remaining_lives())

achievement("Boss Battle Bouncing", 
    "Defeat a boss with no more than 5 bounces off the paddle and no more than one lost ball", 5,
    trigger = once(boss_hp() == 10) &&
              boss_hp() == 0 &&
              disable_when(repeated(6, paddle_bounce())) &&
              disable_when(repeated(2, ball_lost())) &&
              (always_false() || never(start_boss()))
)

achievement("Strategic Targeting", "Advance to a boss with no more than 5 bounces off the paddle", 5,
    trigger = advance_to_boss() &&
              disable_when(repeated(6, paddle_bounce()), 
                           until=current_round() != prev(current_round()))
)

achievement("Tiny Juggling", "Bounce the ball off of a reduced paddle 10 times without losing the ball", 5,
    trigger = !in_demo() &&
              measured(repeated(10, paddle_bounce())) &&
              never(ball_lost()) &&
              never(byte(0x106d) != 4) // shrunken paddle
)

achievement("100k", "Have a score of at least 100,000", 5,
    trigger = !in_demo() && score_XX0000() >= 10 && prev(score_XX0000()) < 10
)

achievement("200k", "Have a score of at least 200,000", 10,
    trigger = !in_demo() && score_XX0000() >= 20 && prev(score_XX0000()) < 20
)

achievement("300k", "Have a score of at least 300,000", 10,
    trigger = !in_demo() && score_XX0000() >= 30 && prev(score_XX0000()) < 30
)

leaderboard("Highest Score", "Highest score at game over or victory",
    start = (game_state() == state_in_level && !in_demo() && remaining_lives() == 0) ||
            game_state() == state_game_over || game_state() == state_ending,
    submit = always_true(),
    cancel = always_false(),
    value = score()
)
