#pragma once

#include <array>
#include <bit>
#include <cstdint>

using Mask = std::uint32_t;
using Targets = std::array<Mask, 12>;

struct SquareGame {
    Targets targets{};
    int count = 0;

    SquareGame after(Mask x, Mask o) const {
        SquareGame child;
        for (int i = 0; i < count; ++i) {
            if ((targets[i] & o) == 0)
                child.targets[child.count++] = targets[i] & ~x;
        }
        return child;
    }

    // On a two-cell target Maker can force the reply at the opposite endpoint.
    bool forcedAttack() const {
        for (int i = 0; i < count; ++i)
            if (std::popcount(targets[i]) <= 1) return true;
        for (int i = 0; i < count; ++i) {
            Mask pair = targets[i];
            if (std::popcount(pair) != 2) continue;
            Mask a = pair & -pair;
            Mask b = pair ^ a;
            if (after(a, b).forcedAttack() || after(b, a).forcedAttack()) return true;
        }
        return false;
    }

    // Allow a few general Maker moves before finishing with forced replies.
    bool attack(int depth) const {
        if (forcedAttack()) return true;
        if (depth == 0) return false;
        Mask active = 0;
        for (int i = 0; i < count; ++i) active |= targets[i];
        for (Mask xs = active; xs; xs &= xs - 1) {
            Mask x = xs & -xs;
            bool coversAllReplies = true;
            for (Mask os = active ^ x; os; os &= os - 1) {
                Mask o = os & -os;
                if (!after(x, o).attack(depth - 1)) {
                    coversAllReplies = false;
                    break;
                }
            }
            if (coversAllReplies) return true;
        }
        return false;
    }
};

inline bool checkSupports(const SquareGame& square, int limit, int depth) {
    // Cells off every target have no effect. Breaker passing is dominated by
    // taking a free active cell, since deleting targets can only help Breaker.
    Mask active = 0;
    for (int i = 0; i < square.count; ++i) active |= square.targets[i];
    for (Mask support = active; ; support = (support - 1) & active) {
        if (std::popcount(support) <= limit) {
            SquareGame game = square;
            for (int i = 0; i < game.count; ++i) game.targets[i] &= support;
            bool won = game.forcedAttack();
            for (int d = 1; !won && d <= depth; ++d) won = game.attack(d);
            if (!won) return false;
        }
        if (support == 0) return true;
    }
}
