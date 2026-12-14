function portAdaptiveTenLeanCore(u,base,seed,domain,stats){
"use strict";const ok=u.ok,files={},ledger=[];
ok(seed.root_count===10&&seed.support_row_count===142&&stats.roots===10&&stats.pure_leaf_bindings===1090&&stats.component_uses===29292&&stats.crossing_pairs===23842,"Literal ten-root counts");
function start(name){let out=base[name];ok(typeof out==="string","Baseline "+name);const ops=[];
function sub(before,after,count){const got=out.split(before).length-1;ok(got===(count===undefined?got:count)&&got>0,"Exact port occurrence "+name+" "+before);out=out.split(before).join(after);ops.push({before,after,count:got});}
function labels(){for(const[a,b]of [["AdaptiveFive","AdaptiveTen"],["ADAPTIVE-FIVE","ADAPTIVE-TEN"],["ADAPTIVE_FIVE","ADAPTIVE_TEN"],["adaptive_five","adaptive_ten"]])if(out.includes(a))sub(a,b);}
function finish(target=name){files[target]=out;ledger.push({source:name,target,operations:ops});}
return{sub,labels,finish};}
let e=start("generate_certificate.py");e.labels();
e.sub("five literal H7 starts","ten literal H7 starts",1);e.sub("all545 actual pure embeddings","all1090 actual pure embeddings",1);
e.sub("BOUNDED-FIVE-H7-ADAPTIVE-CANDIDATE-SEED-V1","BOUNDED-TEN-H7-ADAPTIVE-CANDIDATE-SEED-V1",1);
e.sub('H7_MASK_SHA="ebab605f16b3e3c63e6d7cc55de1a4ef07037687e8a12252834cc41c67554532"','H7_MASK_SHA="'+domain.H7_mask.sha256+'"',1);
e.sub('H8_MASK_SHA="7ece1aa1826ffb8db6ff74a751934f12335619fa7c93a0f8745b95c6dfceb024"','H8_MASK_SHA="'+domain.H8_mask.sha256+'"',1);
e.sub("MAX_FILES=128","MAX_FILES=129",1);
e.sub('descriptor["set_bits"]==5','descriptor["set_bits"]==10',1);e.sub("len(set(indices))==5","len(set(indices))==10",1);
e.sub('domain["selected_positions"]==candidate["root_count"]==5','domain["selected_positions"]==candidate["root_count"]==10',1);
e.sub('len(roots)==5 and len(rows)==candidate["support_row_count"]==101','len(roots)==10 and len(rows)==candidate["support_row_count"]==142',1);
e.sub("[123213,124583,124905,125507,219932]",JSON.stringify(seed.H7),1);
e.sub("[115177,116507,116821,117409,208089]",JSON.stringify(seed.H8),1);
e.sub("[24,104,24,104,24]",JSON.stringify(seed.O8),1);
e.sub('domain["selected_pure_leaf_bindings"]==545','domain["selected_pure_leaf_bindings"]==1090',1);
e.sub("len(bindings)==545 and counter_timing_checks==555","len(bindings)==1090 and counter_timing_checks==1110",1);
e.sub("len(leaves)==545 and used==set(range(1,102))","len(leaves)==1090 and used==set(range(1,143))",1);
e.sub("sum(len(row[4]) for row in leaves)==14665 and crossing_count==11940","sum(len(row[4]) for row in leaves)==29292 and crossing_count==23842",1);
e.sub("admitted.length = 5","admitted.length = 10",1);
e.sub('"H7_positions":5,"pure_leaf_bindings":545','"H7_positions":10,"pure_leaf_bindings":1090',1);
e.sub('"adaptive_move_books":5','"adaptive_move_books":10',1);
e.sub("frozen_545_selectors_preserved","frozen_1090_selectors_preserved",1);
e.sub('"candidate_rows":101','"candidate_rows":142',1);e.finish();
e=start("runner.py");e.labels();
e.sub('"H7_positions":5','"H7_positions":10',1);
e.sub('"pure_leaf_bindings":545,"candidate_rows":101,"used_supports":101','"pure_leaf_bindings":1090,"candidate_rows":142,"used_supports":142',1);
e.sub('"component_uses":14665,"crossing_pairs":11940','"component_uses":29292,"crossing_pairs":23842',1);
e.sub('"adaptive_move_books":5,"adaptive_replies_per_book":109,"counter_X8_timing_checks":555','"adaptive_move_books":10,"adaptive_replies_per_book":109,"counter_X8_timing_checks":1110',1);
e.sub("fd47cbeec25f5da128af810bcade5753e4b17ed9","78e61077415feb6cdcbc80a04d3dcd526d3af6f6",1);
e.sub('report["pure_leaf_bindings"]==545','report["pure_leaf_bindings"]==1090',1);
e.sub('report["H7_positions"]==5','report["H7_positions"]==10',1);
e.sub('report["candidate_rows"]==101 and report["used_supports"]==101','report["candidate_rows"]==142 and report["used_supports"]==142',1);
e.sub('report["adaptive_move_books"]==5','report["adaptive_move_books"]==10',1);
e.sub('report["counter_timing_checks"]==555','report["counter_timing_checks"]==1110',1);
e.sub("frozen_545_selectors_preserved","frozen_1090_selectors_preserved",1);
e.sub('len(set(report["indices"]))==5','len(set(report["indices"]))==10',1);
e.sub('report["component_uses"]==14665 and report["crossing_pairs"]==11940','report["component_uses"]==29292 and report["crossing_pairs"]==23842',1);
e.sub('for i in range(18)','for i in range(35)',1);
e.sub('len(report["files"])==local_count+22<=112','len(report["files"])==local_count+39<=129',1);e.finish();
e=start("AuditAdaptiveFiveH7.lean");e.labels();e.finish("AuditAdaptiveTenH7.lean");
return{files,ledger,format:"ADAPTIVE-TEN-LEAN-CORE-PORT-V1",baseline:"b77e334b42c11049ec124147fb1c668553a2ac9f",groups:ledger.reduce((n,r)=>n+r.operations.length,0),replacements:ledger.reduce((n,r)=>n+r.operations.reduce((m,z)=>m+z.count,0),0),no_foundation_edits:true,no_new_proof_primitive:true,source_execution:false,Lean_kernel_compilation:false};
}