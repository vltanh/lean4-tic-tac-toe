function prepareHard24PublicSourcePacket(u,git,consumerRaw,transport,refs,observed){
"use strict";
const expectedConsumer={bytes:17656,sha256:"160464864cf21a47b145f55d0099f9b94316a7ecfdea707a6b847a63d656a44b"};
u.checked(u.bytes(consumerRaw),expectedConsumer);u.ok(git.gitBlob(u.bytes(consumerRaw))==="48dc11e742357e7dcd68b4ad02f8a7ab2130aecc","Frozen Lean004 receiver");
const accepted=eval("("+consumerRaw+")")(transport,u,refs,observed);
u.ok(accepted.status==="ACCEPT_COMPILED_HARD24_LEAN_INSTANCE"&&accepted.concrete_Lean_instance===true&&accepted.complete_singleton_H6_nonloss===true&&accepted.ordinary_opening_complete===false,"Actual compiled local instance required");
const a=u.parse(refs.authority),binding=u.parse(refs.source_binding),G="ordinary-5x5x5/FiveCube/Hard131268Early24",generation=u.parse(transport.files[G+"/generation.json"].text);
const rawPin=s=>({...u.rawMeta(u.bytes(s)),git_blob:git.gitBlob(u.bytes(s))}),sources=[];
for(const path of Object.keys(generation.files).sort()){
 const f=transport.files[path];u.ok(f&&typeof f.text==="string","Complete literal source "+path);
 u.ok(path.endsWith(".lean")&&(path.startsWith(G+"/")||path==="ordinary-5x5x5/scripts/AuditHard131268Early24.lean"),"Only literal source additions");
 const pin=rawPin(f.text);u.ok(u.same({bytes:pin.bytes,sha256:pin.sha256},generation.files[path])&&u.same(f.pin,generation.files[path]),"Exact accepted source bytes");
 sources.push({path,...pin});
}
u.ok(sources.length===accepted.generated_source_files,"All original Lean sources retained");
const publicHead="e0434aa29996b9a4b6d7f8a09c3a5b4ef21f584b";
const replacements=[{"path":"ordinary-5x5x5/FiveCube.lean","role":"conditional_public_replacement","old":{"git_blob":"a0012426a3a329501ad4ef9225ffe2e06a2e04fc","bytes":709,"sha256":"65f97abbcf5317f1e00749e507b810f703fdaac1cd10dcca615f820c2cbb155a"},"replacement":{"git_blob":"7455491e0272069e355089ed4e0ac70cb73d5814","bytes":752,"sha256":"9abd84995938324ed5b5aafcfd849f4b91c1f6744a1ff444e917c00759c38f03"}},{"path":".github/workflows/lean_action_ci.yml","role":"conditional_public_replacement","old":{"git_blob":"b0f39133205087ea114ad6b3a8ee4198076b454b","bytes":4258,"sha256":"a13ae1583f0972735a2ef5ec18f69e5ecee20d22e985c4e707029e9d0a0fa689"},"replacement":{"git_blob":"d3912733495030d5fff52b5cc6e3d03666ce1f9d","bytes":4441,"sha256":"a4cdb54fdea88005614170bfcf44593cb39510803ed943fbf6b3e954fa1bb6ee"}},{"path":"ordinary-5x5x5/lakefile.toml","role":"conditional_public_replacement","old":{"git_blob":"76c62f2576e76dc52ac6cbbebdea6ff2121ef031","bytes":142,"sha256":"b21803703915b013410c083b8f09a43c1c64097464048f49f241d3968f5a2091"},"replacement":{"git_blob":"8950a400a4a4bd1e8d643aa291cef0b94429d8f2","bytes":187,"sha256":"66ec171dcd255a4189e0b3e9a7e66f2cc4762c79d62b9e3acafaa56fef4ecf95"}}];
const foundationPins={"TicTacToe/Common/Bitboard.lean":"406c41895ad8f1ee8f579eb12536290969c6f90b","TicTacToe/Common/Board.lean":"39fa513b39b4705bdc7999689c8a110529b41ee7","TicTacToe/Common/Enumeration.lean":"7cfabb974aec9a3b9629543c638743254787624d","TicTacToe/Common/GuardEmbedding.lean":"25571247f8d6e8488b43de1337112ecc4aadcf72","TicTacToe/Common/LocalFamilies.lean":"e19620296f0d0ec41ab4a194e43c29728bd3dc9d","TicTacToe/Common/LocalMoves.lean":"23b55ea6b367d4897128511a5bad4f7ba8feb299","TicTacToe/Common/Misere.lean":"be254cb613a6f76fdff54eda9253f1dd3a5c5e85","TicTacToe/Common/Ordinary.lean":"78164419ab50f7cc5fc371b05d9553a151a96f08","TicTacToe/Common/OrdinaryAcross.lean":"555a2651bc74da878ae07b0faf74074761174b44","TicTacToe/Common/OrdinaryMoves.lean":"9bec08358a62d87e763f3f0dca8f3d04ec3e75cc","TicTacToe/Common/OrdinarySymmetry.lean":"ebb01db005164a87415a83b1e31517dfa7a293ef","TicTacToe/Common/Pairing.lean":"0c5e808beadcf3bf29d56318db1693bcf30b54b1","TicTacToe/Common/Positional.lean":"f7fdefbc1c08d7fff524a1375fec7991a20e8b3b","ordinary-5x5x5/FiveCube/BitboardDefense.lean":"61dbfa303a6c36494b6a9159e0bf13468d4e4939","ordinary-5x5x5/FiveCube/Board.lean":"b258b7e0455b2a403daad83cd1e2a17ff2d6d482","ordinary-5x5x5/FiveCube/Census.lean":"3ebb3e946fb6cda4345380631934413ae4bc6813","ordinary-5x5x5/FiveCube/CounterDefense.lean":"9d84bc73463d02da0028057406ff628908509aae","ordinary-5x5x5/FiveCube/CounterDefenseGeneral.lean":"b5f0e4e8f0b1c7abb66786089399cb6b0b46d325","ordinary-5x5x5/FiveCube/LocalDefense.lean":"3584db4821360384c04a276d9c3a0175c35a93c4","ordinary-5x5x5/FiveCube/Openings.lean":"6ac9065de1f2a653d65e683ac0e25471409ebe87","ordinary-5x5x5/FiveCube/Pairing.lean":"1683c5b33a63c25ddab130f47d02ec4a56828f6e","ordinary-5x5x5/FiveCube/Positions.lean":"95aa0e1e9c80f2a01bcf285fe8f44d07809b6204"};
const manifest={format:"HARD131268-EARLY24-PUBLIC-CERTIFICATE-MANIFEST-V1",
 theorem:a.formal_entry_theorem,scope:a.expected,research_compilation_accepted:true,
 research_source:accepted.source,original_numeric_binding:rawPin(refs.source_binding),research_authority:rawPin(refs.authority),
 original_log:accepted.original_log,original_run_receipt:accepted.run_receipt,original_generation:accepted.generation,
 required_theorems:a.required_theorems,proof_method:a.proof_trust.checks,allowed_axioms:a.proof_trust.standard_axioms,
 generator:a.files[a.prefix+"/generate.py"],candidate:a.candidate,bindings:a.bindings,
 sources,source_files:sources.length,source_bytes:sources.reduce((s,p)=>s+p.bytes,0),
 public_base_at_preparation:publicHead,preserve_public_foundation_git_ids:foundationPins,
 fresh_integrated_public_build_and_axiom_audit_required:true,ordinary_opening_complete:false,
 explicit_terms_are_formal_evidence:true,candidate_archive_is_not_formal_evidence:true,
 compiled_objects_are_reproducible_not_required_for_public_source:true};
u.ok(manifest.source_bytes===accepted.generated_source_bytes,"Complete source byte total");
const manifestRaw=u.encoded(manifest),manifestPath=G+"/certificate_manifest.json";
const noteRaw="# Concrete hard24 local defense\n\nThe theorem "+a.formal_entry_theorem+
" proves that X cannot force a win from X={0,1,20,60,100,120}, O={4,31,33,62,91}, with O to move. It supplies O6=24 and covers all 113 legal X replies through 112 direct LocalBooks and one two-endpoint general counter backed by two 109-child books.\n\n"+
"The generated Lean files contain explicit proof terms. Finite checks use decide +kernel; the accompanying audit checks every generated declaration and the five exported theorems for unexpected axioms. The candidate archive and Python generator are regeneration provenance, not formal premises.\n\n"+
"The certificate manifest binds every source byte to the successful research compilation and its original evidence. The public tree preserves its existing foundation versions and requires its own FiveCube build and axiom audit. This is a local position theorem; it does not establish an empty-board, opening-class or complete 5×5×5 result.\n";
const supplemental=[{path:manifestPath,text:manifestRaw,...rawPin(manifestRaw)},{path:G+"/README.md",text:noteRaw,...rawPin(noteRaw)}];
return{format:"HARD24-PUBLIC-SOURCE-PACKET-V1",public_base:publicHead,scope:a.expected,
 sources,source_read_rule:"For each source path, use the exact transport.files[path].text; every proposed Git blob is precomputed above.",
 supplemental,replacements,public_foundations_to_preserve:foundationPins,
 required_new_files:sources.length+supplemental.length,public_ref_changed:false,
 fresh_integrated_public_CI_required:true,research_acceptance:accepted.status,ordinary_opening_complete:false};
}