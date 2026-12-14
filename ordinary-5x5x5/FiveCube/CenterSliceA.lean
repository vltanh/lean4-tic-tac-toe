import FiveCube.CenterSliceDataA

namespace FiveCube.CenterSlices
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem book0_0_root : (entry book0_0 25).es = targets data0 0 := by decide +kernel
theorem book0_0_rows0 : (List.range 16).all (fun i => checkNode book0_0 (i+0)) = true := by decide +kernel
theorem book0_0_rows16 : (List.range 10).all (fun i => checkNode book0_0 (i+16)) = true := by decide +kernel

theorem book0_1_root : (entry book0_1 252).es = targets data0 1 := by decide +kernel
theorem book0_1_rows0 : (List.range 16).all (fun i => checkNode book0_1 (i+0)) = true := by decide +kernel
theorem book0_1_rows16 : (List.range 16).all (fun i => checkNode book0_1 (i+16)) = true := by decide +kernel
theorem book0_1_rows32 : (List.range 16).all (fun i => checkNode book0_1 (i+32)) = true := by decide +kernel
theorem book0_1_rows48 : (List.range 16).all (fun i => checkNode book0_1 (i+48)) = true := by decide +kernel
theorem book0_1_rows64 : (List.range 16).all (fun i => checkNode book0_1 (i+64)) = true := by decide +kernel
theorem book0_1_rows80 : (List.range 16).all (fun i => checkNode book0_1 (i+80)) = true := by decide +kernel
theorem book0_1_rows96 : (List.range 16).all (fun i => checkNode book0_1 (i+96)) = true := by decide +kernel
theorem book0_1_rows112 : (List.range 16).all (fun i => checkNode book0_1 (i+112)) = true := by decide +kernel
theorem book0_1_rows128 : (List.range 16).all (fun i => checkNode book0_1 (i+128)) = true := by decide +kernel
theorem book0_1_rows144 : (List.range 16).all (fun i => checkNode book0_1 (i+144)) = true := by decide +kernel
theorem book0_1_rows160 : (List.range 16).all (fun i => checkNode book0_1 (i+160)) = true := by decide +kernel
theorem book0_1_rows176 : (List.range 16).all (fun i => checkNode book0_1 (i+176)) = true := by decide +kernel
theorem book0_1_rows192 : (List.range 16).all (fun i => checkNode book0_1 (i+192)) = true := by decide +kernel
theorem book0_1_rows208 : (List.range 16).all (fun i => checkNode book0_1 (i+208)) = true := by decide +kernel
theorem book0_1_rows224 : (List.range 16).all (fun i => checkNode book0_1 (i+224)) = true := by decide +kernel
theorem book0_1_rows240 : (List.range 13).all (fun i => checkNode book0_1 (i+240)) = true := by decide +kernel

theorem book0_2_root : (entry book0_2 101).es = targets data0 2 := by decide +kernel
theorem book0_2_rows0 : (List.range 16).all (fun i => checkNode book0_2 (i+0)) = true := by decide +kernel
theorem book0_2_rows16 : (List.range 16).all (fun i => checkNode book0_2 (i+16)) = true := by decide +kernel
theorem book0_2_rows32 : (List.range 16).all (fun i => checkNode book0_2 (i+32)) = true := by decide +kernel
theorem book0_2_rows48 : (List.range 16).all (fun i => checkNode book0_2 (i+48)) = true := by decide +kernel
theorem book0_2_rows64 : (List.range 16).all (fun i => checkNode book0_2 (i+64)) = true := by decide +kernel
theorem book0_2_rows80 : (List.range 16).all (fun i => checkNode book0_2 (i+80)) = true := by decide +kernel
theorem book0_2_rows96 : (List.range 6).all (fun i => checkNode book0_2 (i+96)) = true := by decide +kernel

theorem book0_3_root : (entry book0_3 46).es = targets data0 3 := by decide +kernel
theorem book0_3_rows0 : (List.range 16).all (fun i => checkNode book0_3 (i+0)) = true := by decide +kernel
theorem book0_3_rows16 : (List.range 16).all (fun i => checkNode book0_3 (i+16)) = true := by decide +kernel
theorem book0_3_rows32 : (List.range 15).all (fun i => checkNode book0_3 (i+32)) = true := by decide +kernel

theorem book0_4_root : (entry book0_4 386).es = targets data0 4 := by decide +kernel
theorem book0_4_rows0 : (List.range 16).all (fun i => checkNode book0_4 (i+0)) = true := by decide +kernel
theorem book0_4_rows16 : (List.range 16).all (fun i => checkNode book0_4 (i+16)) = true := by decide +kernel
theorem book0_4_rows32 : (List.range 16).all (fun i => checkNode book0_4 (i+32)) = true := by decide +kernel
theorem book0_4_rows48 : (List.range 16).all (fun i => checkNode book0_4 (i+48)) = true := by decide +kernel
theorem book0_4_rows64 : (List.range 16).all (fun i => checkNode book0_4 (i+64)) = true := by decide +kernel
theorem book0_4_rows80 : (List.range 16).all (fun i => checkNode book0_4 (i+80)) = true := by decide +kernel
theorem book0_4_rows96 : (List.range 16).all (fun i => checkNode book0_4 (i+96)) = true := by decide +kernel
theorem book0_4_rows112 : (List.range 16).all (fun i => checkNode book0_4 (i+112)) = true := by decide +kernel
theorem book0_4_rows128 : (List.range 16).all (fun i => checkNode book0_4 (i+128)) = true := by decide +kernel
theorem book0_4_rows144 : (List.range 16).all (fun i => checkNode book0_4 (i+144)) = true := by decide +kernel
theorem book0_4_rows160 : (List.range 16).all (fun i => checkNode book0_4 (i+160)) = true := by decide +kernel
theorem book0_4_rows176 : (List.range 16).all (fun i => checkNode book0_4 (i+176)) = true := by decide +kernel
theorem book0_4_rows192 : (List.range 16).all (fun i => checkNode book0_4 (i+192)) = true := by decide +kernel
theorem book0_4_rows208 : (List.range 16).all (fun i => checkNode book0_4 (i+208)) = true := by decide +kernel
theorem book0_4_rows224 : (List.range 16).all (fun i => checkNode book0_4 (i+224)) = true := by decide +kernel
theorem book0_4_rows240 : (List.range 16).all (fun i => checkNode book0_4 (i+240)) = true := by decide +kernel
theorem book0_4_rows256 : (List.range 16).all (fun i => checkNode book0_4 (i+256)) = true := by decide +kernel
theorem book0_4_rows272 : (List.range 16).all (fun i => checkNode book0_4 (i+272)) = true := by decide +kernel
theorem book0_4_rows288 : (List.range 16).all (fun i => checkNode book0_4 (i+288)) = true := by decide +kernel
theorem book0_4_rows304 : (List.range 16).all (fun i => checkNode book0_4 (i+304)) = true := by decide +kernel
theorem book0_4_rows320 : (List.range 16).all (fun i => checkNode book0_4 (i+320)) = true := by decide +kernel
theorem book0_4_rows336 : (List.range 16).all (fun i => checkNode book0_4 (i+336)) = true := by decide +kernel
theorem book0_4_rows352 : (List.range 16).all (fun i => checkNode book0_4 (i+352)) = true := by decide +kernel
theorem book0_4_rows368 : (List.range 16).all (fun i => checkNode book0_4 (i+368)) = true := by decide +kernel
theorem book0_4_rows384 : (List.range 3).all (fun i => checkNode book0_4 (i+384)) = true := by decide +kernel

end FiveCube.CenterSlices
