// Emails: ronavraham1999@gmail.com_michael9090124@gmail.comlac

#pragma once
#include <stdexcept>
#include <string>

namespace coup {

struct GameError : public std::runtime_error {
    using std::runtime_error::runtime_error;
};

namespace err {
    inline const std::string not_enough_coins(const std::string& what){
        return "not enough coins for " + what;
    }
    inline const std::string target_eliminated(){
        return "cannot choose an eliminated target";
    }
    inline const std::string self_coup(){
        return "cannot perform coup on yourself";
    }
    inline const std::string gather_under_sanction(){
        return "gather is forbidden while sanctioned";
    }
    inline const std::string tax_under_sanction(){
        return "tax is forbidden while sanctioned";
    }
    inline const std::string arrest_zero(){
        return "cannot arrest a target with 0 coins";
    }
    inline const std::string arrest_streak(){
        return "cannot arrest the same target consecutively";
    }
    inline const std::string arrest_jam(){
        return "cannot perform arrest this turn (jam active)";
    }
    inline const std::string bribe_under_coup(){
        return "bribe is forbidden while coup is mandatory (requires 11+)";
    }
    inline const std::string skip_forbidden(){
        return "cannot skip when coup is mandatory";
    }
    inline const std::string winner_not_ready(){
        return "the game is still active";
    }
    inline const std::string draw_no_single_winner(){
        return "the game ended in a draw—no single winner";
    }
}

}
