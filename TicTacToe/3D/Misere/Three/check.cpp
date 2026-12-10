// Reproduce with: c++ -O3 -std=c++20 check.cpp -o check && ./check
// Optional argument 0, 1, 4, or 13 checks one opening (corner, edge, face, center).
// Cell numbers 0 through 26 run in order x + 3*y + 9*z.
#include "minimax.hpp"
#include <iostream>
#include <string_view>

using namespace cubic_misere;

// With the center claimed, answer every move by reflecting it through the
// center. Any first-player line off the center would mirror a line already
// made by the second player. Any line through the center is split. Check
// that every possible complete assignment of pairs gives the second player
// a losing line, so a draw under this strategy is also impossible.
bool center_wins_by_reflection() {
    for (unsigned choices = 0; choices < (1u << 13); ++choices) {
        Mask second = 0;
        for (int i = 0; i < 13; ++i) {
            int cell = (choices & (1u << i)) ? i : 26 - i;
            second |= 1u << cell;
        }
        if (std::none_of(lines.begin(), lines.end(), [second](Mask line) {
            return (line & second) == line;
        })) return false;
    }
    return true;
}

int main(int argc, char **argv) {
    std::string_view selected = argc > 1 ? argv[1] : "all";
    if (argc > 2 || (selected != "all" && selected != "0" && selected != "1"
                     && selected != "4" && selected != "13")) {
        std::cerr << "Usage: check [0|1|4|13|all]\n";
        return 2;
    }
    build_lines();
    if (selected == "all" || selected == "13") {
        if (!center_wins_by_reflection()) return 1;
        std::cout << "Opening cell 13, value for first player: 1 (reflection)" << std::endl;
    }
    // The cube's rotations and reflections identify all corners (0),
    // all edge centers (1), and all face centers (4), respectively.
    // To refute an opening, one winning second-player reply suffices.
    // Verify all continuations after the indicated reply with the first
    // player to move. The recursive search itself assumes no winning moves.
    const std::array<std::array<int, 2>, 3> tests{{{0, 14}, {1, 3}, {4, 14}}};
    for (auto [i, reply] : tests) {
        if (selected != "all" && (selected.size() != 1 || selected[0] - '0' != i)) continue;
        int result = value(1u << i, 1u << reply, 0, 0);
        std::cout << "Opening " << i << ", reply " << reply
                  << ", value for first player: " << result << std::endl;
        if (result != -1) return 1;
    }
}
