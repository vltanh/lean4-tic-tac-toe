import FiveCube.CenterSliceDataB

namespace FiveCube.CenterSlices
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem book1_0_root : (entry book1_0 78).es = targets data1 0 := by decide +kernel
theorem book1_0_rows0 : (List.range 16).all (fun i => checkNode book1_0 (i+0)) = true := by decide +kernel
theorem book1_0_rows16 : (List.range 16).all (fun i => checkNode book1_0 (i+16)) = true := by decide +kernel
theorem book1_0_rows32 : (List.range 16).all (fun i => checkNode book1_0 (i+32)) = true := by decide +kernel
theorem book1_0_rows48 : (List.range 16).all (fun i => checkNode book1_0 (i+48)) = true := by decide +kernel
theorem book1_0_rows64 : (List.range 15).all (fun i => checkNode book1_0 (i+64)) = true := by decide +kernel

theorem book1_1_root : (entry book1_1 80).es = targets data1 1 := by decide +kernel
theorem book1_1_rows0 : (List.range 16).all (fun i => checkNode book1_1 (i+0)) = true := by decide +kernel
theorem book1_1_rows16 : (List.range 16).all (fun i => checkNode book1_1 (i+16)) = true := by decide +kernel
theorem book1_1_rows32 : (List.range 16).all (fun i => checkNode book1_1 (i+32)) = true := by decide +kernel
theorem book1_1_rows48 : (List.range 16).all (fun i => checkNode book1_1 (i+48)) = true := by decide +kernel
theorem book1_1_rows64 : (List.range 16).all (fun i => checkNode book1_1 (i+64)) = true := by decide +kernel
theorem book1_1_rows80 : (List.range 1).all (fun i => checkNode book1_1 (i+80)) = true := by decide +kernel

theorem book1_2_root : (entry book1_2 481).es = targets data1 2 := by decide +kernel
theorem book1_2_rows0 : (List.range 16).all (fun i => checkNode book1_2 (i+0)) = true := by decide +kernel
theorem book1_2_rows16 : (List.range 16).all (fun i => checkNode book1_2 (i+16)) = true := by decide +kernel
theorem book1_2_rows32 : (List.range 16).all (fun i => checkNode book1_2 (i+32)) = true := by decide +kernel
theorem book1_2_rows48 : (List.range 16).all (fun i => checkNode book1_2 (i+48)) = true := by decide +kernel
theorem book1_2_rows64 : (List.range 16).all (fun i => checkNode book1_2 (i+64)) = true := by decide +kernel
theorem book1_2_rows80 : (List.range 16).all (fun i => checkNode book1_2 (i+80)) = true := by decide +kernel
theorem book1_2_rows96 : (List.range 16).all (fun i => checkNode book1_2 (i+96)) = true := by decide +kernel
theorem book1_2_rows112 : (List.range 16).all (fun i => checkNode book1_2 (i+112)) = true := by decide +kernel
theorem book1_2_rows128 : (List.range 16).all (fun i => checkNode book1_2 (i+128)) = true := by decide +kernel
theorem book1_2_rows144 : (List.range 16).all (fun i => checkNode book1_2 (i+144)) = true := by decide +kernel
theorem book1_2_rows160 : (List.range 16).all (fun i => checkNode book1_2 (i+160)) = true := by decide +kernel
theorem book1_2_rows176 : (List.range 16).all (fun i => checkNode book1_2 (i+176)) = true := by decide +kernel
theorem book1_2_rows192 : (List.range 16).all (fun i => checkNode book1_2 (i+192)) = true := by decide +kernel
theorem book1_2_rows208 : (List.range 16).all (fun i => checkNode book1_2 (i+208)) = true := by decide +kernel
theorem book1_2_rows224 : (List.range 16).all (fun i => checkNode book1_2 (i+224)) = true := by decide +kernel
theorem book1_2_rows240 : (List.range 16).all (fun i => checkNode book1_2 (i+240)) = true := by decide +kernel
theorem book1_2_rows256 : (List.range 16).all (fun i => checkNode book1_2 (i+256)) = true := by decide +kernel
theorem book1_2_rows272 : (List.range 16).all (fun i => checkNode book1_2 (i+272)) = true := by decide +kernel
theorem book1_2_rows288 : (List.range 16).all (fun i => checkNode book1_2 (i+288)) = true := by decide +kernel
theorem book1_2_rows304 : (List.range 16).all (fun i => checkNode book1_2 (i+304)) = true := by decide +kernel
theorem book1_2_rows320 : (List.range 16).all (fun i => checkNode book1_2 (i+320)) = true := by decide +kernel
theorem book1_2_rows336 : (List.range 16).all (fun i => checkNode book1_2 (i+336)) = true := by decide +kernel
theorem book1_2_rows352 : (List.range 16).all (fun i => checkNode book1_2 (i+352)) = true := by decide +kernel
theorem book1_2_rows368 : (List.range 16).all (fun i => checkNode book1_2 (i+368)) = true := by decide +kernel
theorem book1_2_rows384 : (List.range 16).all (fun i => checkNode book1_2 (i+384)) = true := by decide +kernel
theorem book1_2_rows400 : (List.range 16).all (fun i => checkNode book1_2 (i+400)) = true := by decide +kernel
theorem book1_2_rows416 : (List.range 16).all (fun i => checkNode book1_2 (i+416)) = true := by decide +kernel
theorem book1_2_rows432 : (List.range 16).all (fun i => checkNode book1_2 (i+432)) = true := by decide +kernel
theorem book1_2_rows448 : (List.range 16).all (fun i => checkNode book1_2 (i+448)) = true := by decide +kernel
theorem book1_2_rows464 : (List.range 16).all (fun i => checkNode book1_2 (i+464)) = true := by decide +kernel
theorem book1_2_rows480 : (List.range 2).all (fun i => checkNode book1_2 (i+480)) = true := by decide +kernel

theorem book1_3_root : (entry book1_3 262).es = targets data1 3 := by decide +kernel
theorem book1_3_rows0 : (List.range 16).all (fun i => checkNode book1_3 (i+0)) = true := by decide +kernel
theorem book1_3_rows16 : (List.range 16).all (fun i => checkNode book1_3 (i+16)) = true := by decide +kernel
theorem book1_3_rows32 : (List.range 16).all (fun i => checkNode book1_3 (i+32)) = true := by decide +kernel
theorem book1_3_rows48 : (List.range 16).all (fun i => checkNode book1_3 (i+48)) = true := by decide +kernel
theorem book1_3_rows64 : (List.range 16).all (fun i => checkNode book1_3 (i+64)) = true := by decide +kernel
theorem book1_3_rows80 : (List.range 16).all (fun i => checkNode book1_3 (i+80)) = true := by decide +kernel
theorem book1_3_rows96 : (List.range 16).all (fun i => checkNode book1_3 (i+96)) = true := by decide +kernel
theorem book1_3_rows112 : (List.range 16).all (fun i => checkNode book1_3 (i+112)) = true := by decide +kernel
theorem book1_3_rows128 : (List.range 16).all (fun i => checkNode book1_3 (i+128)) = true := by decide +kernel
theorem book1_3_rows144 : (List.range 16).all (fun i => checkNode book1_3 (i+144)) = true := by decide +kernel
theorem book1_3_rows160 : (List.range 16).all (fun i => checkNode book1_3 (i+160)) = true := by decide +kernel
theorem book1_3_rows176 : (List.range 16).all (fun i => checkNode book1_3 (i+176)) = true := by decide +kernel
theorem book1_3_rows192 : (List.range 16).all (fun i => checkNode book1_3 (i+192)) = true := by decide +kernel
theorem book1_3_rows208 : (List.range 16).all (fun i => checkNode book1_3 (i+208)) = true := by decide +kernel
theorem book1_3_rows224 : (List.range 16).all (fun i => checkNode book1_3 (i+224)) = true := by decide +kernel
theorem book1_3_rows240 : (List.range 16).all (fun i => checkNode book1_3 (i+240)) = true := by decide +kernel
theorem book1_3_rows256 : (List.range 7).all (fun i => checkNode book1_3 (i+256)) = true := by decide +kernel

theorem book1_4_root : (entry book1_4 44).es = targets data1 4 := by decide +kernel
theorem book1_4_rows0 : (List.range 16).all (fun i => checkNode book1_4 (i+0)) = true := by decide +kernel
theorem book1_4_rows16 : (List.range 16).all (fun i => checkNode book1_4 (i+16)) = true := by decide +kernel
theorem book1_4_rows32 : (List.range 13).all (fun i => checkNode book1_4 (i+32)) = true := by decide +kernel

end FiveCube.CenterSlices
