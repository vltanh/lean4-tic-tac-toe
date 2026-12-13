function testHard24PublicValidationBinder(u,git,prepare,refs){
"use strict";
const cases=[],test=(name,fn,reject=false)=>{let error,result;try{result=fn();}catch(e){error=String(e.message||e);}const passed=reject?!!error:!error;cases.push({name,passed,expected:reject?"reject":"accept synthetic metadata",...(error?{error}:{})});u.ok(passed,"Public validation test "+name+" "+(error||""));return result;};
const clone=x=>JSON.parse(JSON.stringify(x));
const made=test("exact synthetic accepted source binds detached public candidate",()=>prepare(u,git,refs));
const a=u.parse(made.authority);
test("all source changes and public foundations are retained",()=>{
 u.ok(a.public_base==="e0434aa29996b9a4b6d7f8a09c3a5b4ef21f584b"&&a.public_foundations["TicTacToe/Common/Misere.lean"]==="be254cb613a6f76fdff54eda9253f1dd3a5c5e85","Public basis");
 u.ok(a.public_foundations["TicTacToe/Common/OrdinarySymmetry.lean"]==="ebb01db005164a87415a83b1e31517dfa7a293ef"&&a.public_foundations["TicTacToe/Common/Pairing.lean"]==="0c5e808beadcf3bf29d56318db1693bcf30b54b1","Other preserved public foundations");
 u.ok(a.source_files.length+5===Object.keys(a.expected_git_diff).length&&Object.values(a.expected_git_diff).filter(v=>v.status==="M").length===3,"Complete exact public diff");
 u.ok(Object.keys(a.public_files).length===a.source_files.length+32,"Complete source/config/foundation union");
});
test("workflow is fully bound without publishing",()=>{
 u.ok(made.workflow.includes(a.candidate.head_sha)&&made.workflow.includes(made.authority_pin.sha256),"Immutable workflow values");
 u.ok(!made.workflow.includes("__PUBLIC_CANDIDATE_SHA__")&&!made.workflow.includes("__AUTHORITY_SHA256__"),"No unresolved placeholders");
 u.ok(made.public_ref_changed===false&&made.actual_compilation_executed===false&&a.concrete_public_Lean_instance===false&&a.ordinary_opening_complete===false,"No validation/publication claim");
 u.ok(a.fresh_public_build_required&&a.research_build_does_not_replace_public_validation&&u.same(a.expected_phases,["toolchain","build","axioms"]),"Fresh integrated gate");
});
test("candidate must be directly based on current public commit",()=>prepare(u,git,{...refs,candidate:{...refs.candidate,parent_sha:"1".repeat(40)}}),true);
test("failed research job cannot authorize integration",()=>prepare(u,git,{...refs,observed:{...refs.observed,job_conclusion:"failure"}}),true);
test("older research foundation cannot replace newer public foundation",()=>{
 const r={...refs,public_unchanged:{...refs.public_unchanged}};r.public_unchanged["TicTacToe/Common/Misere.lean"]+="\n";return prepare(u,git,r);
},true);
test("changed public config rejects",()=>{
 const r={...refs,public_unchanged:{...refs.public_unchanged}};r.public_unchanged["lakefile.toml"]+="\n";return prepare(u,git,r);
},true);
test("missing original accepted Lean source rejects",()=>{
 const r={...refs,research_transport:clone(refs.research_transport)};delete r.research_transport.files[a.source_files[0].path];return prepare(u,git,r);
},true);
test("changed validator rejects",()=>prepare(u,git,{...refs,validator:refs.validator+"\n"}),true);
test("changed workflow template rejects",()=>prepare(u,git,{...refs,workflow_template:refs.workflow_template+"\n"}),true);
test("changed public replacement rejects",()=>{
 const r={...refs,public_replacements:{...refs.public_replacements}};r.public_replacements["ordinary-5x5x5/FiveCube.lean"]+="\n";return prepare(u,git,r);
},true);
test("extra public replacement is not authorized",()=>{
 const r={...refs,public_replacements:{...refs.public_replacements,"ordinary-5x5x5/FiveCube/Board.lean":"bad"}};return prepare(u,git,r);
},true);
return{format:"HARD24-PUBLIC-VALIDATION-BINDER-SYNTHETIC-TESTS-V1",synthetic_only:true,original_outputs_read:false,Lean_or_Python_executed:false,public_ref_changed:false,passed:cases.every(x=>x.passed),cases,
 synthetic_source_files:a.source_files.length,synthetic_public_inputs:Object.keys(a.public_files).length,synthetic_public_changes:Object.keys(a.expected_git_diff).length};
}