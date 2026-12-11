// Fresh universal small-board lower bound for the fixed X0 early104 profile.
#include "slices/square_game.hpp"
#include <iostream>
int main(){
    Targets lines{};
    for(int r=0;r<5;r++)for(int c=0;c<5;c++){
        Mask p=1U<<(5*r+c);lines[r]|=p;lines[5+c]|=p;
        if(r==c)lines[10]|=p;if(r+c==4)lines[11]|=p;
    }
    const Mask x=1U,o=(1U<<4)|(1U<<20);
    SquareGame actual;
    for(Mask line:lines)if(!(line&o))actual.targets[actual.count++]=line&~x;
    const bool excluded=checkSupports(actual,9,2);
    std::cout<<"{\"axis\":2,\"layer\":0,\"fixed_x\":[0],\"fixed_o\":[20,100],\"local_x_mask\":1,\"local_o_mask\":1048592,\"all_supports_at_most9_losing\":"<<(excluded?"true":"false")<<",\"general_maker_moves\":2,\"ordinary_policy_impossibility_claimed\":false}\n";
    return excluded?0:1;
}
