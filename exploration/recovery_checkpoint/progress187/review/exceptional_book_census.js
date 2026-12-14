function censusEightExceptionalBooks(u,g,previous,authority,receipt){
 u.ok(previous.book_count===7&&receipt.sourceCompletionAccepted===true&&receipt.H6_roots===1,"Accepted book premises");
 const books=[...previous.books,{H5:91,O5:30,X6:109,after_o6:[4,20,30,31,33,62],book_id:"H5_91_X6_109",first_callbacks:113,x6:[0,1,60,91,109,120]}],distinct=new Set();let callbacks=0;
 for(const book of books){u.ok(!g.won(book.x6)&&!g.won(book.after_o6)&&!book.x6.some(p=>book.after_o6.includes(p)),"Actual nonterminal book prefix");let count=0;for(const x of g.B.filter(p=>!book.x6.includes(p)&&!book.after_o6.includes(p))){const xx=g.sort([...book.x6,x]);u.ok(!g.won(xx),"Actual X7 before defensive O7");count++;distinct.add(xx.join(",")+"|"+book.after_o6.join(","));}u.ok(count===113,"All legal first callbacks");callbacks+=count;}
 u.ok(callbacks===904&&distinct.size===883,"Exact eight-book census");
 return{format:"CHECKPOINT187-ACCEPTED-EXCEPTIONAL-BOOK-BOARD-CENSUS-V1",book_count:8,books,first_callbacks:callbacks,distinct_post_X7_boards:distinct.size,all_X_before_O_checked:true,separate_O5_frames_preserved:true,authority_blobs:[...previous.authority_blobs,authority],source_recoveries:[...previous.source_recoveries,"feb282beb49d3c36bd0b8f644f565a62d384197f"],H591_parent_complete:false,whole_game_complete:false};
}
