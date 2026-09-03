// You Don't Know Jack
// #ID = 16707

// In a 7-question game, question 5 is usually a dis-or-dat or threeway
//  - $2000 from dis-or-dat or $5000 from threeway, $10000 from Jack Attack. Need $5000-$8000 from other questions. 
//  - Need $4000 less if you can get all the Jack Attack questions.
// In a 21-question game, question 10 is usually a threeway, and question 8/15/16 is a dis-or-dat.
//  - Round 2 starts at question 11 and all the questions in round 2 are worth double.
//  - You should be able to get at least $5000 from the threeway and $5000 from the dis-or-dat.
//    assuming you get another $7000 from round 1, and $10000 from the Jack Attack, that's $32000
//    and you only need to get another $18000 from the round 2 questions to get $50000.
//    Just do well in the mini-games and don't guess if you don't know the high pointers.
//  - Target: $12000 coming out of threeway and into round two.
//            $40000 going into round 21 (jack attack) lets you miss one, or skip two.
    

function game_info_ptr() => tbyte(0x1FFFE8) // 0A99B4 (US) | 08A5F4 (DE)
function is_us() => word(0x1FFFE8) == 0x99B4
function is_de() => word(0x1FFFE8) == 0xA5F4
function game_info(us_addr) => game_info_ptr() - 0x0A99B4 + us_addr 

// $0A9936: [16-bit] Number of questions in game
function number_of_questions_in_game() => word(game_info(0x0A9936))

// $0A9938: [16-bit] Number of players
function number_of_players() => word(game_info(0x0A9938))

// $0A993C: [16-bit] Question index
//          0=first
//          6=seventh
function question_index() => word(game_info(0x0A993C)) + 1

// $0A993E: [16-bit] Question type
//          0=None
//          1=Normal
//          2=Dis or dat
//          3=Threeway
//          4=Jack attack
function question_type() => word(game_info(0x0A993E)) // A993E (US) |  8A57E (DE)
type_normal = 1
type_disordat = 2
type_threeway = 3
type_jack_attack = 4

function game_state_us() => word(0x0AADA8)
function game_state_de() => word(0x08B82C)
state_reading_question = 5

// $0AB440: [32-bit] Player 1 Money
function player_1_money_us() => dword(0x0AB440)
function player_1_money_de() => dword(0x08C000)
function player_1_money_value() => max_of(measured(player_1_money_us(), when=is_us()),
                                          measured(player_1_money_de(), when=is_de()))

player_count_lookup = {
    2: " | 2 Players",
    3: " | 3 Players",
}

rich_presence_conditional_display(number_of_questions_in_game() == 0, "Starting a game")

rich_presence_conditional_display(question_index() > number_of_questions_in_game(),
    "${0} | Final after {1}{2}",
    rich_presence_value("Money", player_1_money_value()),
    rich_presence_value("QuestionCount", number_of_questions_in_game()),
    rich_presence_lookup("PlayerCount", number_of_players(), player_count_lookup)
)

rich_presence_display("${0} | Question {1}/{2}{3}",
    rich_presence_value("Money", player_1_money_value()),
    rich_presence_value("QuestionIndex", question_index()),
    rich_presence_value("QuestionCount", number_of_questions_in_game()),
    rich_presence_lookup("PlayerCount", number_of_players(), player_count_lookup)
)

function solo_score(questions, target_score) => number_of_players() == 1 &&
                                                number_of_questions_in_game() == questions &&
                                                question_index() == questions + 1 &&
                                                ((
                                                   is_us() &&
                                                   player_1_money_us() >= target_score &&
                                                   // prevent negative scores from counting
                                                   player_1_money_us() < 1000000000
                                                ) || (
                                                   is_de() && 
                                                   player_1_money_de() >= target_score &&
                                                   // prevent negative scores from counting
                                                   player_1_money_de() < 1000000000
                                                ))
                                                
achievement("You Made It Through An Entire Game By Yourself", 
            "Complete a 7-question solo game with at least $10,000", 2, type="win_condition",
            trigger = solo_score(7, 10000)
)

achievement("Look to Your Left, Look to Your Right", 
            "Complete a 7-question solo game with at least $15,000", 5,
            trigger = solo_score(7, 15000)
)

achievement("I Couldn't Have Done A Better Job Myself", 
            "Complete a 7-question solo game with at least $20,000", 10,
            trigger = solo_score(7, 20000)
)

achievement("Who Needs Friends",
            "Complete a 21-question solo game with at least $25,000", 5, type="win_condition",
            trigger = solo_score(21, 25000)
)

achievement("The Best Guest We Had the Whole Game",
            "Complete a 21-question solo game with at least $40,000", 10,
            trigger = solo_score(21, 40000)
)

achievement("Returning Champion", 
            "Finish 3 games with a positive score in a single session", 3,
            trigger = 
            ((
                measured(repeated(3,
                    is_us() &&
                    question_index() == number_of_questions_in_game() + 1 &&
                    prev(question_index()) == number_of_questions_in_game() &&
                    player_1_money_us() > 0 &&
                    player_1_money_us() < 1000000000 // prevent negative scores from counting
                ))
            ) || (
                measured(repeated(3,
                    is_de() &&
                    question_index() == number_of_questions_in_game() + 1 &&
                    prev(question_index()) == number_of_questions_in_game() &&
                    player_1_money_de() > 0 &&
                    player_1_money_de() < 1000000000 // prevent negative scores from counting
                ))
            ))
)

// $500/answer in round 1, $1000/answer in round 2
function disordat_incorrect_answers_us() => word(0x0ac1d6)
function disordat_correct_answers_us() => word(0x0ac1d8)
function disordat_incorrect_answers_de() => word(0x08ccea)
function disordat_correct_answers_de() => word(0x08ccec)
achievement("Dis or Dat", "Get all 7 answers right in a Dis-or-dat round with no mistakes", 5,
            trigger = never(question_type() != type_disordat) &&
                      ((
                          unless(!is_us()) &&
                          once(disordat_correct_answers_us() == 0 &&
                               game_state_us() == 0 && prev(game_state_us()) != 0) &&
                          never(disordat_incorrect_answers_us() != 0) &&
                          trigger_when(disordat_correct_answers_us() == 7)                          
                      ) || (
                          unless(!is_de()) &&
                          once(disordat_correct_answers_de() == 0 &&
                               game_state_de() == 0 && prev(game_state_de()) != 0) &&
                          never(disordat_incorrect_answers_de() != 0) &&
                          trigger_when(disordat_correct_answers_de() == 7)
                      ))
)

// Always appears as question 10 in 21 question game. Sometimes appears instead of a dis-or-dat
// in a 7-question game. Correct answers are always worth $1000.
function threeway_money_us() => dword(0x0ac040)
function threeway_money_de() => dword(0x08cb54)
achievement("Threeway", "Get all 7 answers right in a threeway round with no mistakes", 5,
            trigger = never(question_type() != type_threeway) &&
                      ((
                          unless(!is_us()) &&
                          once(threeway_money_us() == 0 && game_state_us() == 1) &&
                          never(threeway_money_us() < prev(threeway_money_us())) &&
                          never(threeway_money_us() > 100000000) && // prevent zero to negative
                          trigger_when(threeway_money_us() == 7000)                        
                      ) || (
                          unless(!is_de()) &&
                          once(threeway_money_de() == 0 && game_state_de() == 1) &&
                          never(threeway_money_de() < prev(threeway_money_de())) &&
                          never(threeway_money_de() > 100000000) && // prevent zero to negative
                          trigger_when(threeway_money_de() == 7000)                          
                      ))
)

// TODO: does a 21-question Jack Attack award 14000 or 28000?
function jackattack_money_us() => dword(0x0ac520)
function jackattack_money_de() => dword(0x08d034)
achievement("Jack Attack", "Get all 7 answers right in a Jack Attack round with no mistakes", 5,
            trigger = never(question_type() != type_jack_attack) &&
                      ((
                          unless(!is_us()) &&
                          once(jackattack_money_us() == 0 && 
                               game_state_us() == 0 && prev(game_state_us()) != 0) &&
                          never(jackattack_money_us() < prev(jackattack_money_us())) &&
                          trigger_when(jackattack_money_us() == 14000)                    
                      ) || (
                          unless(!is_de()) &&
                          once(jackattack_money_de() == 0 && 
                               game_state_de() == 0 && prev(game_state_de()) != 0) &&
                          never(jackattack_money_de() < prev(jackattack_money_de())) &&
                          trigger_when(jackattack_money_de() == 14000)                          
                      ))
)

leaderboard("7-Question solo", "Highest score after a 7-question solo game",
            start = question_index() == 8 && 
                    number_of_questions_in_game() == 7 &&
                    number_of_players() == 1,
            submit = always_true(),
            cancel = always_false(),
            value = player_1_money_value()
)

leaderboard("21-Question solo", "Highest score after a 21-question solo game",
            start = question_index() == 22 && 
                    number_of_questions_in_game() == 21 &&
                    number_of_players() == 1,
            submit = always_true(),
            cancel = always_false(),
            value = player_1_money_value()
)


