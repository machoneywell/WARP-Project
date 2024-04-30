Channel Analysis for graph: StressTest4
Scheduler Name: Priority
numFaults: 0Channel/Time Slot	0	1	2	3	4	5	6	7	8	9	10	11
Channel 0	sleep	if has(F1) push(F1: B -> C, #1)	wait(#1)	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 1	sleep	wait(#2)	if has(F1) push(F1: C -> D, #2) else pull(F1: B -> C, #2)	wait(#2)	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 2	sleep	wait(#3)	if has(F1) push(F1: C -> D, #3) else pull(F1: B -> C, #3)	wait(#3)	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 3	if has(F4) push(F4: A -> B, #1)	wait(#1)	if has(F1) push(F1: C -> D, #4)	wait(#4)	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 4	if has(F4) push(F4: A -> B, #2)	wait(#2)	if has(F2) push(F2: C -> D, #7)	wait(#7)	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 5	if has(F4) push(F4: A -> B, #3)	wait(#3)	wait(#1)	if has(F2) push(F2: D -> E, #1) else pull(F2: C -> D, #1)	wait(#1)	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 6	if has(F5) push(F5: A -> B, #4)	wait(#4)	wait(#2)	if has(F2) push(F2: D -> E, #2) else pull(F2: C -> D, #2)	if has(F2) push(F2: E -> F, #2) else wait(#2)	wait(#2)	sleep	sleep	sleep	sleep	sleep	sleep
Channel 7	sleep	if has(F4) push(F4: B -> C, #6)	wait(#6)	wait(#3)	if has(F2) push(F2: E -> F, #3) else pull(F2: D -> E, #3)	if has(F2) push(F2: F -> G, #1) else wait(#3)	wait(#1)	sleep	sleep	sleep	sleep	sleep
Channel 8	wait(#7)	if has(F4) push(F4: B -> C, #7) else pull(F5: A -> B, #7)	wait(#7)	wait(#4)	if has(F2) push(F2: E -> F, #4) else pull(F2: D -> E, #4)	if has(F2) push(F2: F -> G, #2) else wait(#4)	if has(F2) push(F2: G -> H, #2) else wait(#2)	wait(#2)	sleep	sleep	sleep	sleep
Channel 9	if has(F5) push(F5: A -> B, #8)	wait(#8)	if has(F3) push(F3: C -> D, #5)	wait(#5)	wait(#3)	if has(F2) push(F2: F -> G, #3) else pull(F2: E -> F, #3)	if has(F2) push(F2: G -> H, #3) else wait(#3)	if has(F2) push(F2: H -> I, #1) else wait(#3)	wait(#1)	sleep	sleep	sleep
Channel 10	if has(F7) push(F7: A -> B, #9)	wait(#9)	if has(F3) push(F3: C -> D, #6)	wait(#6)	wait(#4)	if has(F2) push(F2: F -> G, #4) else pull(F2: E -> F, #4)	if has(F2) push(F2: G -> H, #4) else wait(#4)	if has(F2) push(F2: H -> I, #2) else wait(#4)	wait(#2)	sleep	sleep	sleep
Channel 11	sleep	wait(#7)	if has(F3) push(F3: C -> D, #7) else pull(F4: B -> C, #7)	wait(#7)	sleep	wait(#5)	if has(F2) push(F2: G -> H, #5) else pull(F2: F -> G, #5)	if has(F2) push(F2: H -> I, #3) else wait(#5)	wait(#3)	sleep	sleep	sleep
Channel 12	sleep	if has(F4) push(F4: B -> C, #8)	wait(#8)	if has(F3) push(F3: D -> E, #5)	wait(#5)	sleep	if has(F2) push(F2: G -> H, #6)	wait(#6)	sleep	sleep	sleep	sleep
Channel 13	sleep	if has(F5) push(F5: B -> C, #2)	wait(#2)	wait(#2)	if has(F3) push(F3: E -> J, #2) else pull(F3: D -> E, #2)	sleep	sleep	if has(F2) push(F2: H -> I, #4)	wait(#4)	wait(#2)	sleep	sleep
Channel 14	sleep	if has(F5) push(F5: B -> C, #3)	wait(#3)	wait(#3)	if has(F3) push(F3: E -> J, #3) else pull(F3: D -> E, #3)	sleep	sleep	sleep	sleep	if has(F3) push(F3: J -> K, #1) else wait(#3)	wait(#1)	sleep
Channel 15	wait(#4)	if has(F5) push(F5: B -> C, #4) else pull(F7: A -> B, #4)	wait(#4)	wait(#4)	if has(F3) push(F3: E -> J, #4) else pull(F3: D -> E, #4)	sleep	sleep	sleep	sleep	if has(F3) push(F3: J -> K, #2) else wait(#4)	if has(F3) push(F3: K -> L, #2) else wait(#2)	wait(#2)
Channel 16	if has(F7) push(F7: A -> B, #5)	wait(#5)	if has(F4) push(F4: C -> D, #3)	wait(#3)	wait(#3)	sleep	sleep	sleep	sleep	if has(F3) push(F3: J -> K, #3) else pull(F3: E -> J, #3)	if has(F3) push(F3: K -> L, #3) else wait(#3)	wait(#3)
Channel 17	if has(F9) push(F9: A -> B, #2)	wait(#2)	wait(#0)	if has(F4) push(F4: D -> E, #0) else pull(F4: C -> D, #0)	wait(#0)	sleep	sleep	sleep	sleep	wait(#4)	if has(F3) push(F3: K -> L, #4) else pull(F3: J -> K, #4)	wait(#4)
Channel 18	if has(F9) push(F9: A -> B, #3)	wait(#3)	wait(#1)	if has(F4) push(F4: D -> E, #1) else pull(F4: C -> D, #1)	wait(#1)	sleep	sleep	sleep	sleep	if has(F3) push(F3: J -> K, #5)	wait(#5)	sleep
Channel 19	if has(F9) push(F9: A -> B, #4)	wait(#4)	wait(#2)	if has(F4) push(F4: D -> E, #2) else pull(F4: C -> D, #2)	wait(#2)	sleep	sleep	sleep	sleep	sleep	if has(F3) push(F3: K -> L, #6)	wait(#6)
Channel 20	sleep	if has(F1) push(F1: B -> C, #4)	wait(#4)	sleep	if has(F4) push(F4: E -> J, #6)	sleep	sleep	sleep	sleep	wait(#6)	sleep	sleep
Channel 21	sleep	wait(#5)	if has(F1) push(F1: C -> D, #5) else pull(F1: B -> C, #5)	wait(#5)	wait(#2)	sleep	sleep	sleep	sleep	if has(F4) push(F4: J -> K, #2) else pull(F4: E -> J, #2)	wait(#2)	sleep
Channel 22	sleep	wait(#6)	if has(F1) push(F1: C -> D, #6) else pull(F1: B -> C, #6)	wait(#6)	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 23	sleep	sleep	if has(F1) push(F1: C -> D, #7)	wait(#7)	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 24	sleep	sleep	wait(#3)	if has(F4) push(F4: D -> E, #3) else pull(F4: C -> D, #3)	if has(F4) push(F4: E -> J, #8) else wait(#3)	sleep	sleep	sleep	sleep	if has(F4) push(F4: J -> K, #3) else wait(#8)	if has(F4) push(F4: K -> L, #3) else wait(#3)	wait(#3)
Channel 25	sleep	if has(F5) push(F5: B -> C, #5)	wait(#5)	wait(#9)	if has(F4) push(F4: E -> J, #9) else pull(F4: D -> E, #9)	sleep	sleep	sleep	sleep	if has(F4) push(F4: J -> K, #4) else wait(#9)	if has(F4) push(F4: K -> L, #4) else wait(#4)	wait(#4)
Channel 26	sleep	if has(F6) push(F6: B -> C, #6)	wait(#6)	wait(#0)	if has(F4) push(F4: E -> J, #0) else pull(F4: D -> E, #0)	sleep	sleep	sleep	sleep	if has(F4) push(F4: J -> K, #5) else wait(#0)	if has(F4) push(F4: K -> L, #5) else wait(#5)	wait(#5)
Channel 27	sleep	sleep	if has(F5) push(F5: C -> D, #5)	wait(#5)	wait(#6)	sleep	sleep	sleep	sleep	if has(F4) push(F4: J -> K, #6) else pull(F4: E -> J, #6)	if has(F4) push(F4: K -> L, #6) else wait(#6)	wait(#6)
Channel 28	sleep	sleep	wait(#4)	if has(F5) push(F5: D -> E, #4) else pull(F5: C -> D, #4)	wait(#4)	sleep	sleep	sleep	sleep	if has(F4) push(F4: J -> K, #7)	wait(#7)	sleep
Channel 29	sleep	sleep	wait(#5)	if has(F5) push(F5: D -> E, #5) else pull(F5: C -> D, #5)	wait(#5)	sleep	sleep	sleep	sleep	sleep	if has(F4) push(F4: K -> L, #8)	wait(#8)
Channel 30	sleep	sleep	wait(#6)	if has(F5) push(F5: D -> E, #6) else pull(F5: C -> D, #6)	wait(#6)	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 31	sleep	if has(F6) push(F6: B -> C, #7)	wait(#7)	if has(F5) push(F5: D -> E, #7)	wait(#7)	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 32	sleep	if has(F6) push(F6: B -> C, #8)	wait(#8)	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 33	sleep	sleep	if has(F6) push(F6: C -> D, #3)	wait(#3)	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 34	sleep	sleep	if has(F6) push(F6: C -> D, #4)	wait(#4)	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 35	sleep	wait(#5)	if has(F6) push(F6: C -> D, #5) else pull(F7: B -> C, #5)	wait(#5)	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 36	sleep	wait(#0)	if has(F7) push(F7: C -> D, #0) else pull(F7: B -> C, #0)	wait(#0)	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 37	sleep	wait(#1)	if has(F7) push(F7: C -> D, #1) else pull(F7: B -> C, #1)	if has(F7) push(F7: D -> E, #1) else wait(#1)	wait(#1)	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 38	sleep	wait(#2)	if has(F7) push(F7: C -> D, #2) else pull(F7: B -> C, #2)	if has(F7) push(F7: D -> E, #2) else wait(#2)	wait(#2)	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 39	sleep	sleep	wait(#3)	if has(F7) push(F7: D -> E, #3) else pull(F7: C -> D, #3)	wait(#3)	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 40	sleep	if has(F1) push(F1: B -> C, #7)	wait(#7)	if has(F7) push(F7: D -> E, #4)	wait(#4)	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 41	sleep	wait(#8)	if has(F1) push(F1: C -> D, #8) else pull(F1: B -> C, #8)	wait(#8)	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 42	sleep	wait(#9)	if has(F1) push(F1: C -> D, #9) else pull(F1: B -> C, #9)	wait(#9)	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 43	sleep	sleep	if has(F1) push(F1: C -> D, #0)	wait(#0)	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 44	sleep	sleep	if has(F8) push(F8: C -> D, #2)	wait(#2)	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 45	sleep	sleep	wait(#3)	if has(F8) push(F8: D -> E, #3) else pull(F8: C -> D, #3)	wait(#3)	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 46	sleep	sleep	wait(#4)	if has(F8) push(F8: D -> E, #4) else pull(F8: C -> D, #4)	if has(F8) push(F8: E -> F, #0) else wait(#4)	wait(#0)	sleep	sleep	sleep	sleep	sleep	sleep
Channel 47	sleep	if has(F9) push(F9: B -> C, #1)	wait(#1)	wait(#1)	if has(F8) push(F8: E -> F, #1) else pull(F8: D -> E, #1)	if has(F8) push(F8: F -> G, #1) else wait(#1)	wait(#1)	sleep	sleep	sleep	sleep	sleep
Channel 48	sleep	if has(F9) push(F9: B -> C, #2)	wait(#2)	wait(#2)	if has(F8) push(F8: E -> F, #2) else pull(F8: D -> E, #2)	if has(F8) push(F8: F -> G, #2) else wait(#2)	if has(F8) push(F8: G -> H, #2) else wait(#2)	wait(#2)	sleep	sleep	sleep	sleep
Channel 49	sleep	if has(F9) push(F9: B -> C, #3)	wait(#3)	sleep	wait(#3)	if has(F8) push(F8: F -> G, #3) else pull(F8: E -> F, #3)	if has(F8) push(F8: G -> H, #3) else wait(#3)	if has(F8) push(F8: H -> I, #5) else wait(#3)	wait(#5)	sleep	sleep	sleep
Channel 50	sleep	sleep	if has(F2) push(F2: C -> D, #0)	wait(#0)	wait(#4)	if has(F8) push(F8: F -> G, #4) else pull(F8: E -> F, #4)	if has(F8) push(F8: G -> H, #4) else wait(#4)	if has(F8) push(F8: H -> I, #6) else wait(#4)	wait(#6)	sleep	sleep	sleep
Channel 51	sleep	sleep	wait(#5)	if has(F2) push(F2: D -> E, #5) else pull(F2: C -> D, #5)	wait(#5)	wait(#5)	if has(F8) push(F8: G -> H, #5) else pull(F8: F -> G, #5)	if has(F8) push(F8: H -> I, #7) else wait(#5)	wait(#7)	sleep	sleep	sleep
Channel 52	sleep	sleep	wait(#6)	if has(F2) push(F2: D -> E, #6) else pull(F2: C -> D, #6)	if has(F2) push(F2: E -> F, #7) else wait(#6)	wait(#7)	if has(F8) push(F8: G -> H, #6)	wait(#6)	sleep	sleep	sleep	sleep
Channel 53	sleep	if has(F9) push(F9: B -> C, #4)	wait(#4)	wait(#8)	if has(F2) push(F2: E -> F, #8) else pull(F2: D -> E, #8)	if has(F2) push(F2: F -> G, #6) else wait(#8)	wait(#6)	if has(F8) push(F8: H -> I, #8)	wait(#8)	sleep	sleep	sleep
Channel 54	sleep	sleep	sleep	wait(#9)	if has(F2) push(F2: E -> F, #9) else pull(F2: D -> E, #9)	if has(F2) push(F2: F -> G, #7) else wait(#9)	if has(F2) push(F2: G -> H, #7) else wait(#7)	wait(#7)	sleep	sleep	sleep	sleep
Channel 55	sleep	sleep	if has(F3) push(F3: C -> D, #8)	wait(#8)	wait(#8)	if has(F2) push(F2: F -> G, #8) else pull(F2: E -> F, #8)	if has(F2) push(F2: G -> H, #8) else wait(#8)	if has(F2) push(F2: H -> I, #5) else wait(#8)	wait(#5)	sleep	sleep	sleep
Channel 56	sleep	sleep	if has(F3) push(F3: C -> D, #9)	wait(#9)	wait(#9)	if has(F2) push(F2: F -> G, #9) else pull(F2: E -> F, #9)	if has(F2) push(F2: G -> H, #9) else wait(#9)	if has(F2) push(F2: H -> I, #6) else wait(#9)	wait(#6)	sleep	sleep	sleep
Channel 57	sleep	sleep	if has(F3) push(F3: C -> D, #0)	wait(#0)	sleep	wait(#0)	if has(F2) push(F2: G -> H, #0) else pull(F2: F -> G, #0)	if has(F2) push(F2: H -> I, #7) else wait(#0)	wait(#7)	sleep	sleep	sleep
Channel 58	sleep	sleep	sleep	if has(F3) push(F3: D -> E, #9)	wait(#9)	sleep	if has(F2) push(F2: G -> H, #1)	wait(#1)	sleep	sleep	sleep	sleep
Channel 59	sleep	sleep	sleep	wait(#6)	if has(F3) push(F3: E -> J, #6) else pull(F3: D -> E, #6)	sleep	sleep	if has(F2) push(F2: H -> I, #8)	wait(#8)	wait(#6)	sleep	sleep
Channel 60	sleep	if has(F1) push(F1: B -> C, #0)	wait(#0)	wait(#7)	if has(F3) push(F3: E -> J, #7) else pull(F3: D -> E, #7)	sleep	sleep	sleep	sleep	if has(F3) push(F3: J -> K, #7) else wait(#7)	wait(#7)	sleep
Channel 61	sleep	wait(#1)	if has(F1) push(F1: C -> D, #1) else pull(F1: B -> C, #1)	wait(#1)	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 62	sleep	wait(#2)	if has(F1) push(F1: C -> D, #2) else pull(F1: B -> C, #2)	wait(#2)	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 63	sleep	sleep	if has(F1) push(F1: C -> D, #3)	wait(#3)	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 64	sleep	sleep	sleep	wait(#8)	if has(F3) push(F3: E -> J, #8) else pull(F3: D -> E, #8)	sleep	sleep	sleep	sleep	if has(F3) push(F3: J -> K, #8) else wait(#8)	if has(F3) push(F3: K -> L, #7) else wait(#8)	wait(#7)
Channel 65	sleep	sleep	if has(F9) push(F9: C -> D, #1)	wait(#1)	wait(#9)	sleep	sleep	sleep	sleep	if has(F3) push(F3: J -> K, #9) else pull(F3: E -> J, #9)	if has(F3) push(F3: K -> L, #9) else wait(#9)	wait(#9)
Channel 66	sleep	sleep	wait(#5)	if has(F9) push(F9: D -> E, #5) else pull(F9: C -> D, #5)	wait(#5)	sleep	sleep	sleep	sleep	wait(#0)	if has(F3) push(F3: K -> L, #0) else pull(F3: J -> K, #0)	wait(#0)
Channel 67	sleep	sleep	wait(#6)	if has(F9) push(F9: D -> E, #6) else pull(F9: C -> D, #6)	wait(#6)	sleep	sleep	sleep	sleep	if has(F3) push(F3: J -> K, #1)	wait(#1)	sleep
Channel 68	sleep	sleep	wait(#7)	if has(F9) push(F9: D -> E, #7) else pull(F9: C -> D, #7)	wait(#7)	sleep	sleep	sleep	sleep	sleep	if has(F3) push(F3: K -> L, #2)	wait(#2)
Channel 69	sleep	sleep	wait(#8)	if has(F9) push(F9: D -> E, #8) else pull(F9: C -> D, #8)	wait(#8)	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 70	sleep	sleep	sleep	if has(F9) push(F9: D -> E, #9)	wait(#9)	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 71	sleep	sleep	sleep	if has(F9) push(F9: D -> E, #0)	wait(#0)	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 72	sleep	sleep	if has(F10) push(F10: C -> D, #6)	wait(#6)	if has(F9) push(F9: E -> J, #5)	sleep	sleep	sleep	sleep	wait(#5)	sleep	sleep
Channel 73	sleep	sleep	if has(F10) push(F10: C -> D, #7)	wait(#7)	wait(#6)	sleep	sleep	sleep	sleep	if has(F9) push(F9: J -> K, #6) else pull(F9: E -> J, #6)	wait(#6)	sleep
Channel 74	sleep	sleep	if has(F10) push(F10: C -> D, #8)	wait(#8)	wait(#7)	sleep	sleep	sleep	sleep	if has(F9) push(F9: J -> K, #7) else pull(F9: E -> J, #7)	if has(F9) push(F9: K -> L, #7) else wait(#7)	wait(#7)
Channel 75	if has(F4) push(F4: A -> B, #4)	wait(#4)	sleep	sleep	wait(#8)	sleep	sleep	sleep	sleep	if has(F9) push(F9: J -> K, #8) else pull(F9: E -> J, #8)	if has(F9) push(F9: K -> L, #8) else wait(#8)	wait(#8)
Channel 76	wait(#9)	if has(F4) push(F4: B -> C, #9) else pull(F4: A -> B, #9)	wait(#9)	sleep	wait(#9)	sleep	sleep	sleep	sleep	if has(F9) push(F9: J -> K, #9) else pull(F9: E -> J, #9)	if has(F9) push(F9: K -> L, #9) else wait(#9)	wait(#9)
Channel 77	wait(#0)	if has(F4) push(F4: B -> C, #0) else pull(F4: A -> B, #0)	if has(F4) push(F4: C -> D, #0) else wait(#0)	wait(#0)	wait(#0)	sleep	sleep	sleep	sleep	if has(F9) push(F9: J -> K, #0) else pull(F9: E -> J, #0)	if has(F9) push(F9: K -> L, #0) else wait(#0)	wait(#0)
Channel 78	sleep	wait(#1)	if has(F4) push(F4: C -> D, #1) else pull(F4: B -> C, #1)	if has(F4) push(F4: D -> E, #6) else wait(#1)	wait(#6)	sleep	sleep	sleep	sleep	if has(F9) push(F9: J -> K, #1)	wait(#1)	sleep
Channel 79	sleep	wait(#2)	if has(F4) push(F4: C -> D, #2) else pull(F4: B -> C, #2)	if has(F4) push(F4: D -> E, #7) else wait(#2)	if has(F4) push(F4: E -> J, #2) else wait(#7)	sleep	sleep	sleep	sleep	wait(#2)	if has(F9) push(F9: K -> L, #2)	wait(#2)
Channel 80	sleep	if has(F1) push(F1: B -> C, #3)	wait(#3)	if has(F10) push(F10: D -> E, #3)	wait(#3)	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 81	sleep	wait(#4)	if has(F1) push(F1: C -> D, #4) else pull(F1: B -> C, #4)	wait(#4)	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 82	sleep	wait(#5)	if has(F1) push(F1: C -> D, #5) else pull(F1: B -> C, #5)	wait(#5)	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 83	if has(F5) push(F5: A -> B, #9)	wait(#9)	if has(F1) push(F1: C -> D, #6)	wait(#6)	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 84	if has(F5) push(F5: A -> B, #0)	wait(#0)	wait(#8)	if has(F4) push(F4: D -> E, #8) else pull(F4: C -> D, #8)	if has(F4) push(F4: E -> J, #3) else wait(#8)	sleep	sleep	sleep	sleep	if has(F4) push(F4: J -> K, #8) else wait(#3)	wait(#8)	sleep
Channel 85	if has(F5) push(F5: A -> B, #1)	wait(#1)	wait(#9)	if has(F4) push(F4: D -> E, #9) else pull(F4: C -> D, #9)	if has(F4) push(F4: E -> J, #4) else wait(#9)	sleep	sleep	sleep	sleep	if has(F4) push(F4: J -> K, #9) else wait(#4)	if has(F4) push(F4: K -> L, #9) else wait(#9)	wait(#9)
Channel 86	sleep	if has(F5) push(F5: B -> C, #6)	wait(#6)	wait(#5)	if has(F4) push(F4: E -> J, #5) else pull(F4: D -> E, #5)	sleep	sleep	sleep	sleep	if has(F4) push(F4: J -> K, #0) else wait(#5)	if has(F4) push(F4: K -> L, #0) else wait(#0)	wait(#0)
Channel 87	sleep	if has(F5) push(F5: B -> C, #7)	wait(#7)	wait(#6)	if has(F4) push(F4: E -> J, #6) else pull(F4: D -> E, #6)	sleep	sleep	sleep	sleep	if has(F4) push(F4: J -> K, #1) else wait(#6)	if has(F4) push(F4: K -> L, #1) else wait(#1)	wait(#1)
Channel 88	sleep	if has(F5) push(F5: B -> C, #8)	wait(#8)	sleep	wait(#2)	sleep	sleep	sleep	sleep	if has(F4) push(F4: J -> K, #2) else pull(F4: E -> J, #2)	if has(F4) push(F4: K -> L, #2) else wait(#2)	wait(#2)
Channel 89	sleep	if has(F5) push(F5: B -> C, #9)	wait(#9)	if has(F10) push(F10: D -> E, #4)	wait(#4)	sleep	sleep	sleep	sleep	if has(F4) push(F4: J -> K, #3)	wait(#3)	sleep
Channel 90	sleep	sleep	if has(F5) push(F5: C -> D, #0)	wait(#0)	if has(F10) push(F10: E -> J, #5)	sleep	sleep	sleep	sleep	wait(#5)	if has(F4) push(F4: K -> L, #4)	wait(#4)
Channel 91	sleep	sleep	wait(#8)	if has(F5) push(F5: D -> E, #8) else pull(F5: C -> D, #8)	wait(#8)	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 92	sleep	sleep	wait(#9)	if has(F5) push(F5: D -> E, #9) else pull(F5: C -> D, #9)	wait(#9)	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 93	sleep	sleep	wait(#0)	if has(F5) push(F5: D -> E, #0) else pull(F5: C -> D, #0)	wait(#0)	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 94	sleep	if has(F6) push(F6: B -> C, #9)	wait(#9)	if has(F5) push(F5: D -> E, #1)	wait(#1)	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 95	sleep	wait(#6)	if has(F6) push(F6: C -> D, #6) else pull(F6: B -> C, #6)	wait(#6)	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 96	sleep	wait(#7)	if has(F6) push(F6: C -> D, #7) else pull(F6: B -> C, #7)	wait(#7)	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 97	sleep	sleep	if has(F6) push(F6: C -> D, #8)	wait(#8)	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 98	sleep	sleep	sleep	wait(#6)	if has(F10) push(F10: E -> J, #6) else pull(F10: D -> E, #6)	sleep	sleep	sleep	sleep	if has(F10) push(F10: J -> K, #5) else wait(#6)	wait(#5)	sleep
Channel 99	sleep	sleep	sleep	wait(#7)	if has(F10) push(F10: E -> J, #7) else pull(F10: D -> E, #7)	sleep	sleep	sleep	sleep	if has(F10) push(F10: J -> K, #7) else wait(#7)	if has(F10) push(F10: K -> L, #6) else wait(#7)	wait(#6)
Channel 100	sleep	if has(F1) push(F1: B -> C, #6)	wait(#6)	sleep	wait(#8)	sleep	sleep	sleep	sleep	if has(F10) push(F10: J -> K, #8) else pull(F10: E -> J, #8)	if has(F10) push(F10: K -> L, #8) else wait(#8)	wait(#8)
Channel 101	sleep	wait(#7)	if has(F1) push(F1: C -> D, #7) else pull(F1: B -> C, #7)	wait(#7)	sleep	sleep	sleep	sleep	sleep	wait(#9)	if has(F10) push(F10: K -> L, #9) else pull(F10: J -> K, #9)	wait(#9)
Channel 102	sleep	wait(#8)	if has(F1) push(F1: C -> D, #8) else pull(F1: B -> C, #8)	wait(#8)	sleep	sleep	sleep	sleep	sleep	if has(F10) push(F10: J -> K, #0)	wait(#0)	sleep
Channel 103	if has(F7) push(F7: A -> B, #6)	wait(#6)	if has(F1) push(F1: C -> D, #9)	wait(#9)	sleep	sleep	sleep	sleep	sleep	sleep	if has(F10) push(F10: K -> L, #1)	wait(#1)
Channel 104	if has(F7) push(F7: A -> B, #7)	wait(#7)	if has(F2) push(F2: C -> D, #3)	wait(#3)	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 105	if has(F7) push(F7: A -> B, #8)	wait(#8)	wait(#9)	if has(F2) push(F2: D -> E, #9) else pull(F2: C -> D, #9)	wait(#9)	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 106	if has(F9) push(F9: A -> B, #5)	wait(#5)	wait(#0)	if has(F2) push(F2: D -> E, #0) else pull(F2: C -> D, #0)	if has(F2) push(F2: E -> F, #2) else wait(#0)	wait(#2)	sleep	sleep	sleep	sleep	sleep	sleep
Channel 107	sleep	if has(F7) push(F7: B -> C, #9)	wait(#9)	wait(#3)	if has(F2) push(F2: E -> F, #3) else pull(F2: D -> E, #3)	if has(F2) push(F2: F -> G, #1) else wait(#3)	wait(#1)	sleep	sleep	sleep	sleep	sleep
Channel 108	wait(#0)	if has(F7) push(F7: B -> C, #0) else pull(F9: A -> B, #0)	wait(#0)	wait(#4)	if has(F2) push(F2: E -> F, #4) else pull(F2: D -> E, #4)	if has(F2) push(F2: F -> G, #2) else wait(#4)	if has(F2) push(F2: G -> H, #2) else wait(#2)	wait(#2)	sleep	sleep	sleep	sleep
Channel 109	if has(F9) push(F9: A -> B, #1)	wait(#1)	if has(F3) push(F3: C -> D, #1)	wait(#1)	wait(#3)	if has(F2) push(F2: F -> G, #3) else pull(F2: E -> F, #3)	if has(F2) push(F2: G -> H, #3) else wait(#3)	if has(F2) push(F2: H -> I, #9) else wait(#3)	wait(#9)	sleep	sleep	sleep
Channel 110	sleep	sleep	if has(F3) push(F3: C -> D, #2)	wait(#2)	wait(#4)	if has(F2) push(F2: F -> G, #4) else pull(F2: E -> F, #4)	if has(F2) push(F2: G -> H, #4) else wait(#4)	if has(F2) push(F2: H -> I, #0) else wait(#4)	wait(#0)	sleep	sleep	sleep
Channel 111	sleep	wait(#3)	if has(F3) push(F3: C -> D, #3) else pull(F7: B -> C, #3)	wait(#3)	sleep	wait(#5)	if has(F2) push(F2: G -> H, #5) else pull(F2: F -> G, #5)	if has(F2) push(F2: H -> I, #1) else wait(#5)	wait(#1)	sleep	sleep	sleep
Channel 112	sleep	if has(F7) push(F7: B -> C, #4)	wait(#4)	if has(F3) push(F3: D -> E, #4)	wait(#4)	sleep	if has(F2) push(F2: G -> H, #6)	wait(#6)	sleep	sleep	sleep	sleep
Channel 113	sleep	if has(F9) push(F9: B -> C, #5)	wait(#5)	wait(#0)	if has(F3) push(F3: E -> J, #0) else pull(F3: D -> E, #0)	sleep	sleep	if has(F2) push(F2: H -> I, #2)	wait(#2)	wait(#0)	sleep	sleep
Channel 114	sleep	if has(F9) push(F9: B -> C, #6)	wait(#6)	wait(#1)	if has(F3) push(F3: E -> J, #1) else pull(F3: D -> E, #1)	sleep	sleep	sleep	sleep	if has(F3) push(F3: J -> K, #2) else wait(#1)	wait(#2)	sleep
Channel 115	sleep	if has(F9) push(F9: B -> C, #7)	wait(#7)	wait(#2)	if has(F3) push(F3: E -> J, #2) else pull(F3: D -> E, #2)	sleep	sleep	sleep	sleep	if has(F3) push(F3: J -> K, #3) else wait(#2)	if has(F3) push(F3: K -> L, #3) else wait(#3)	wait(#3)
Channel 116	sleep	sleep	if has(F7) push(F7: C -> D, #4)	wait(#4)	wait(#4)	sleep	sleep	sleep	sleep	if has(F3) push(F3: J -> K, #4) else pull(F3: E -> J, #4)	if has(F3) push(F3: K -> L, #4) else wait(#4)	wait(#4)
Channel 117	sleep	sleep	wait(#5)	if has(F7) push(F7: D -> E, #5) else pull(F7: C -> D, #5)	wait(#5)	sleep	sleep	sleep	sleep	wait(#5)	if has(F3) push(F3: K -> L, #5) else pull(F3: J -> K, #5)	wait(#5)
Channel 118	sleep	sleep	wait(#6)	if has(F7) push(F7: D -> E, #6) else pull(F7: C -> D, #6)	wait(#6)	sleep	sleep	sleep	sleep	if has(F3) push(F3: J -> K, #6)	wait(#6)	sleep
Channel 119	sleep	sleep	wait(#7)	if has(F7) push(F7: D -> E, #7) else pull(F7: C -> D, #7)	wait(#7)	sleep	sleep	sleep	sleep	sleep	if has(F3) push(F3: K -> L, #7)	wait(#7)
Channel 120	sleep	if has(F1) push(F1: B -> C, #9)	wait(#9)	if has(F7) push(F7: D -> E, #8)	wait(#8)	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 121	sleep	wait(#0)	if has(F1) push(F1: C -> D, #0) else pull(F1: B -> C, #0)	wait(#0)	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 122	sleep	wait(#1)	if has(F1) push(F1: C -> D, #1) else pull(F1: B -> C, #1)	wait(#1)	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 123	sleep	sleep	if has(F1) push(F1: C -> D, #2)	wait(#2)	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 124	sleep	sleep	if has(F8) push(F8: C -> D, #5)	wait(#5)	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 125	sleep	sleep	wait(#7)	if has(F8) push(F8: D -> E, #7) else pull(F8: C -> D, #7)	wait(#7)	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 126	sleep	sleep	wait(#8)	if has(F8) push(F8: D -> E, #8) else pull(F8: C -> D, #8)	if has(F8) push(F8: E -> F, #5) else wait(#8)	wait(#5)	sleep	sleep	sleep	sleep	sleep	sleep
Channel 127	sleep	if has(F9) push(F9: B -> C, #9)	wait(#9)	wait(#6)	if has(F8) push(F8: E -> F, #6) else pull(F8: D -> E, #6)	if has(F8) push(F8: F -> G, #6) else wait(#6)	wait(#6)	sleep	sleep	sleep	sleep	sleep
Channel 128	sleep	sleep	sleep	wait(#7)	if has(F8) push(F8: E -> F, #7) else pull(F8: D -> E, #7)	if has(F8) push(F8: F -> G, #7) else wait(#7)	if has(F8) push(F8: G -> H, #7) else wait(#7)	wait(#7)	sleep	sleep	sleep	sleep
Channel 129	sleep	sleep	if has(F9) push(F9: C -> D, #6)	wait(#6)	wait(#8)	if has(F8) push(F8: F -> G, #8) else pull(F8: E -> F, #8)	if has(F8) push(F8: G -> H, #8) else wait(#8)	if has(F8) push(F8: H -> I, #9) else wait(#8)	wait(#9)	sleep	sleep	sleep
Channel 130	sleep	sleep	if has(F9) push(F9: C -> D, #7)	wait(#7)	wait(#9)	if has(F8) push(F8: F -> G, #9) else pull(F8: E -> F, #9)	if has(F8) push(F8: G -> H, #9) else wait(#9)	if has(F8) push(F8: H -> I, #0) else wait(#9)	wait(#0)	sleep	sleep	sleep
Channel 131	sleep	sleep	if has(F9) push(F9: C -> D, #8)	wait(#8)	sleep	wait(#0)	if has(F8) push(F8: G -> H, #0) else pull(F8: F -> G, #0)	if has(F8) push(F8: H -> I, #1) else wait(#0)	wait(#1)	sleep	sleep	sleep
Channel 132	sleep	sleep	if has(F9) push(F9: C -> D, #9)	wait(#9)	sleep	sleep	if has(F8) push(F8: G -> H, #1)	wait(#1)	sleep	sleep	sleep	sleep
Channel 133	sleep	sleep	if has(F9) push(F9: C -> D, #0)	wait(#0)	sleep	sleep	sleep	if has(F8) push(F8: H -> I, #2)	wait(#2)	sleep	sleep	sleep
Channel 134	sleep	sleep	sleep	if has(F9) push(F9: D -> E, #1)	wait(#1)	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 135	sleep	sleep	sleep	wait(#2)	if has(F9) push(F9: E -> J, #2) else pull(F9: D -> E, #2)	sleep	sleep	sleep	sleep	wait(#2)	sleep	sleep
Channel 136	sleep	sleep	sleep	wait(#3)	if has(F9) push(F9: E -> J, #3) else pull(F9: D -> E, #3)	sleep	sleep	sleep	sleep	if has(F9) push(F9: J -> K, #3) else wait(#3)	wait(#3)	sleep
Channel 137	sleep	sleep	sleep	wait(#4)	if has(F9) push(F9: E -> J, #4) else pull(F9: D -> E, #4)	sleep	sleep	sleep	sleep	if has(F9) push(F9: J -> K, #4) else wait(#4)	if has(F9) push(F9: K -> L, #4) else wait(#4)	wait(#4)
Channel 138	sleep	sleep	sleep	wait(#5)	if has(F9) push(F9: E -> J, #5) else pull(F9: D -> E, #5)	sleep	sleep	sleep	sleep	if has(F9) push(F9: J -> K, #5) else wait(#5)	if has(F9) push(F9: K -> L, #5) else wait(#5)	wait(#5)
Channel 139	sleep	sleep	sleep	wait(#6)	if has(F9) push(F9: E -> J, #6) else pull(F9: D -> E, #6)	sleep	sleep	sleep	sleep	if has(F9) push(F9: J -> K, #6) else wait(#6)	if has(F9) push(F9: K -> L, #6) else wait(#6)	wait(#6)
Channel 140	sleep	if has(F1) push(F1: B -> C, #2)	wait(#2)	sleep	wait(#7)	sleep	sleep	sleep	sleep	if has(F9) push(F9: J -> K, #7) else pull(F9: E -> J, #7)	if has(F9) push(F9: K -> L, #7) else wait(#7)	wait(#7)
Channel 141	sleep	wait(#3)	if has(F1) push(F1: C -> D, #3) else pull(F1: B -> C, #3)	wait(#3)	sleep	sleep	sleep	sleep	sleep	if has(F9) push(F9: J -> K, #8)	wait(#8)	sleep
Channel 142	sleep	wait(#4)	if has(F1) push(F1: C -> D, #4) else pull(F1: B -> C, #4)	wait(#4)	sleep	sleep	sleep	sleep	sleep	sleep	if has(F9) push(F9: K -> L, #9)	wait(#9)
Channel 143	sleep	sleep	if has(F1) push(F1: C -> D, #5)	wait(#5)	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 144	sleep	sleep	if has(F10) push(F10: C -> D, #9)	wait(#9)	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 145	sleep	sleep	wait(#7)	if has(F10) push(F10: D -> E, #7) else pull(F10: C -> D, #7)	wait(#7)	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 146	sleep	sleep	wait(#8)	if has(F10) push(F10: D -> E, #8) else pull(F10: C -> D, #8)	if has(F10) push(F10: E -> J, #9) else wait(#8)	sleep	sleep	sleep	sleep	wait(#9)	sleep	sleep
Channel 147	sleep	sleep	sleep	wait(#0)	if has(F10) push(F10: E -> J, #0) else pull(F10: D -> E, #0)	sleep	sleep	sleep	sleep	if has(F10) push(F10: J -> K, #1) else wait(#0)	wait(#1)	sleep
Channel 148	sleep	sleep	sleep	wait(#1)	if has(F10) push(F10: E -> J, #1) else pull(F10: D -> E, #1)	sleep	sleep	sleep	sleep	if has(F10) push(F10: J -> K, #2) else wait(#1)	if has(F10) push(F10: K -> L, #2) else wait(#2)	wait(#2)
Channel 149	sleep	sleep	sleep	sleep	wait(#3)	sleep	sleep	sleep	sleep	if has(F10) push(F10: J -> K, #3) else pull(F10: E -> J, #3)	if has(F10) push(F10: K -> L, #3) else wait(#3)	wait(#3)
Channel 150	if has(F4) push(F4: A -> B, #7)	wait(#7)	if has(F2) push(F2: C -> D, #6)	wait(#6)	sleep	sleep	sleep	sleep	sleep	wait(#4)	if has(F10) push(F10: K -> L, #4) else pull(F10: J -> K, #4)	wait(#4)
Channel 151	if has(F4) push(F4: A -> B, #8)	wait(#8)	wait(#3)	if has(F2) push(F2: D -> E, #3) else pull(F2: C -> D, #3)	wait(#3)	sleep	sleep	sleep	sleep	if has(F10) push(F10: J -> K, #5)	wait(#5)	sleep
Channel 152	if has(F4) push(F4: A -> B, #9)	wait(#9)	wait(#4)	if has(F2) push(F2: D -> E, #4) else pull(F2: C -> D, #4)	if has(F2) push(F2: E -> F, #7) else wait(#4)	wait(#7)	sleep	sleep	sleep	sleep	if has(F10) push(F10: K -> L, #6)	wait(#6)
Channel 153	sleep	if has(F4) push(F4: B -> C, #3)	wait(#3)	wait(#8)	if has(F2) push(F2: E -> F, #8) else pull(F2: D -> E, #8)	if has(F2) push(F2: F -> G, #6) else wait(#8)	wait(#6)	sleep	sleep	sleep	sleep	sleep
Channel 154	sleep	if has(F4) push(F4: B -> C, #4)	wait(#4)	wait(#9)	if has(F2) push(F2: E -> F, #9) else pull(F2: D -> E, #9)	if has(F2) push(F2: F -> G, #7) else wait(#9)	if has(F2) push(F2: G -> H, #7) else wait(#7)	wait(#7)	sleep	sleep	sleep	sleep
Channel 155	if has(F5) push(F5: A -> B, #2)	wait(#2)	if has(F3) push(F3: C -> D, #4)	wait(#4)	wait(#8)	if has(F2) push(F2: F -> G, #8) else pull(F2: E -> F, #8)	if has(F2) push(F2: G -> H, #8) else wait(#8)	if has(F2) push(F2: H -> I, #3) else wait(#8)	wait(#3)	sleep	sleep	sleep
Channel 156	if has(F5) push(F5: A -> B, #3)	wait(#3)	if has(F3) push(F3: C -> D, #5)	wait(#5)	wait(#9)	if has(F2) push(F2: F -> G, #9) else pull(F2: E -> F, #9)	if has(F2) push(F2: G -> H, #9) else wait(#9)	if has(F2) push(F2: H -> I, #4) else wait(#9)	wait(#4)	sleep	sleep	sleep
Channel 157	sleep	wait(#6)	if has(F3) push(F3: C -> D, #6) else pull(F4: B -> C, #6)	wait(#6)	sleep	wait(#0)	if has(F2) push(F2: G -> H, #0) else pull(F2: F -> G, #0)	if has(F2) push(F2: H -> I, #5) else wait(#0)	wait(#5)	sleep	sleep	sleep
Channel 158	sleep	if has(F4) push(F4: B -> C, #7)	wait(#7)	if has(F3) push(F3: D -> E, #8)	wait(#8)	sleep	if has(F2) push(F2: G -> H, #1)	wait(#1)	sleep	sleep	sleep	sleep
Channel 159	if has(F5) push(F5: A -> B, #4)	wait(#4)	sleep	wait(#4)	if has(F3) push(F3: E -> J, #4) else pull(F3: D -> E, #4)	sleep	sleep	if has(F2) push(F2: H -> I, #6)	wait(#6)	wait(#4)	sleep	sleep
Channel 160	sleep	if has(F1) push(F1: B -> C, #5)	wait(#5)	wait(#5)	if has(F3) push(F3: E -> J, #5) else pull(F3: D -> E, #5)	sleep	sleep	sleep	sleep	if has(F3) push(F3: J -> K, #7) else wait(#5)	wait(#7)	sleep
Channel 161	sleep	wait(#6)	if has(F1) push(F1: C -> D, #6) else pull(F1: B -> C, #6)	wait(#6)	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 162	sleep	wait(#7)	if has(F1) push(F1: C -> D, #7) else pull(F1: B -> C, #7)	wait(#7)	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 163	sleep	wait(#8)	if has(F1) push(F1: C -> D, #8) else pull(F5: B -> C, #8)	wait(#8)	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 164	sleep	if has(F5) push(F5: B -> C, #9)	wait(#9)	wait(#6)	if has(F3) push(F3: E -> J, #6) else pull(F3: D -> E, #6)	sleep	sleep	sleep	sleep	if has(F3) push(F3: J -> K, #8) else wait(#6)	if has(F3) push(F3: K -> L, #8) else wait(#8)	wait(#8)
Channel 165	sleep	sleep	if has(F4) push(F4: C -> D, #5)	wait(#5)	wait(#9)	sleep	sleep	sleep	sleep	if has(F3) push(F3: J -> K, #9) else pull(F3: E -> J, #9)	if has(F3) push(F3: K -> L, #9) else wait(#9)	wait(#9)
Channel 166	sleep	sleep	wait(#2)	if has(F4) push(F4: D -> E, #2) else pull(F4: C -> D, #2)	wait(#2)	sleep	sleep	sleep	sleep	wait(#0)	if has(F3) push(F3: K -> L, #0) else pull(F3: J -> K, #0)	wait(#0)
Channel 167	sleep	sleep	wait(#3)	if has(F4) push(F4: D -> E, #3) else pull(F4: C -> D, #3)	wait(#3)	sleep	sleep	sleep	sleep	if has(F3) push(F3: J -> K, #1)	wait(#1)	sleep
Channel 168	sleep	sleep	wait(#4)	if has(F4) push(F4: D -> E, #4) else pull(F4: C -> D, #4)	wait(#4)	sleep	sleep	sleep	sleep	sleep	if has(F3) push(F3: K -> L, #2)	wait(#2)
Channel 169	sleep	sleep	wait(#5)	if has(F4) push(F4: D -> E, #5) else pull(F4: C -> D, #5)	wait(#5)	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 170	sleep	if has(F5) push(F5: B -> C, #0)	wait(#0)	if has(F4) push(F4: D -> E, #6)	wait(#6)	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 171	sleep	if has(F5) push(F5: B -> C, #1)	wait(#1)	if has(F4) push(F4: D -> E, #7)	wait(#7)	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 172	sleep	sleep	if has(F5) push(F5: C -> D, #4)	wait(#4)	if has(F4) push(F4: E -> J, #8)	sleep	sleep	sleep	sleep	wait(#8)	sleep	sleep
Channel 173	sleep	sleep	if has(F5) push(F5: C -> D, #5)	wait(#5)	wait(#4)	sleep	sleep	sleep	sleep	if has(F4) push(F4: J -> K, #4) else pull(F4: E -> J, #4)	wait(#4)	sleep
Channel 174	sleep	sleep	if has(F5) push(F5: C -> D, #6)	wait(#6)	wait(#5)	sleep	sleep	sleep	sleep	if has(F4) push(F4: J -> K, #5) else pull(F4: E -> J, #5)	if has(F4) push(F4: K -> L, #5) else wait(#5)	wait(#5)
Channel 175	sleep	sleep	if has(F5) push(F5: C -> D, #7)	wait(#7)	wait(#6)	sleep	sleep	sleep	sleep	if has(F4) push(F4: J -> K, #6) else pull(F4: E -> J, #6)	if has(F4) push(F4: K -> L, #6) else wait(#6)	wait(#6)
Channel 176	sleep	if has(F6) push(F6: B -> C, #2)	wait(#2)	sleep	wait(#7)	sleep	sleep	sleep	sleep	if has(F4) push(F4: J -> K, #7) else pull(F4: E -> J, #7)	if has(F4) push(F4: K -> L, #7) else wait(#7)	wait(#7)
Channel 177	sleep	wait(#9)	if has(F6) push(F6: C -> D, #9) else pull(F6: B -> C, #9)	wait(#9)	wait(#8)	sleep	sleep	sleep	sleep	if has(F4) push(F4: J -> K, #8) else pull(F4: E -> J, #8)	if has(F4) push(F4: K -> L, #8) else wait(#8)	wait(#8)
Channel 178	sleep	if has(F6) push(F6: B -> C, #4)	wait(#4)	if has(F5) push(F5: D -> E, #2)	wait(#2)	sleep	sleep	sleep	sleep	if has(F4) push(F4: J -> K, #9)	wait(#9)	sleep
Channel 179	sleep	sleep	sleep	if has(F5) push(F5: D -> E, #3)	wait(#3)	sleep	sleep	sleep	sleep	sleep	if has(F4) push(F4: K -> L, #0)	wait(#0)
Channel 180	sleep	if has(F1) push(F1: B -> C, #8)	wait(#8)	if has(F5) push(F5: D -> E, #4)	wait(#4)	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 181	sleep	wait(#9)	if has(F1) push(F1: C -> D, #9) else pull(F1: B -> C, #9)	wait(#9)	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 182	sleep	wait(#0)	if has(F1) push(F1: C -> D, #0) else pull(F1: B -> C, #0)	wait(#0)	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 183	sleep	sleep	if has(F1) push(F1: C -> D, #1)	wait(#1)	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 184	sleep	sleep	wait(#5)	if has(F5) push(F5: D -> E, #5) else pull(F6: C -> D, #5)	wait(#5)	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 185	sleep	sleep	if has(F6) push(F6: C -> D, #6)	wait(#6)	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 186	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 187	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 188	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 189	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 190	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 191	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 192	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 193	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 194	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 195	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 196	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 197	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 198	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 199	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 200	sleep	if has(F1) push(F1: B -> C, #1)	wait(#1)	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 201	sleep	wait(#2)	if has(F1) push(F1: C -> D, #2) else pull(F1: B -> C, #2)	wait(#2)	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 202	sleep	wait(#3)	if has(F1) push(F1: C -> D, #3) else pull(F1: B -> C, #3)	wait(#3)	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 203	if has(F7) push(F7: A -> B, #9)	wait(#9)	if has(F1) push(F1: C -> D, #4)	wait(#4)	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 204	if has(F7) push(F7: A -> B, #0)	wait(#0)	if has(F2) push(F2: C -> D, #9)	wait(#9)	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 205	if has(F7) push(F7: A -> B, #1)	wait(#1)	wait(#7)	if has(F2) push(F2: D -> E, #7) else pull(F2: C -> D, #7)	wait(#7)	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 206	if has(F9) push(F9: A -> B, #2)	wait(#2)	wait(#8)	if has(F2) push(F2: D -> E, #8) else pull(F2: C -> D, #8)	if has(F2) push(F2: E -> F, #2) else wait(#8)	wait(#2)	sleep	sleep	sleep	sleep	sleep	sleep
Channel 207	sleep	if has(F7) push(F7: B -> C, #5)	wait(#5)	wait(#3)	if has(F2) push(F2: E -> F, #3) else pull(F2: D -> E, #3)	if has(F2) push(F2: F -> G, #1) else wait(#3)	wait(#1)	sleep	sleep	sleep	sleep	sleep
Channel 208	wait(#6)	if has(F7) push(F7: B -> C, #6) else pull(F9: A -> B, #6)	wait(#6)	wait(#4)	if has(F2) push(F2: E -> F, #4) else pull(F2: D -> E, #4)	if has(F2) push(F2: F -> G, #2) else wait(#4)	if has(F2) push(F2: G -> H, #2) else wait(#2)	wait(#2)	sleep	sleep	sleep	sleep
Channel 209	if has(F9) push(F9: A -> B, #7)	wait(#7)	if has(F3) push(F3: C -> D, #7)	wait(#7)	wait(#3)	if has(F2) push(F2: F -> G, #3) else pull(F2: E -> F, #3)	if has(F2) push(F2: G -> H, #3) else wait(#3)	if has(F2) push(F2: H -> I, #7) else wait(#3)	wait(#7)	sleep	sleep	sleep
Channel 210	sleep	sleep	if has(F3) push(F3: C -> D, #8)	wait(#8)	wait(#4)	if has(F2) push(F2: F -> G, #4) else pull(F2: E -> F, #4)	if has(F2) push(F2: G -> H, #4) else wait(#4)	if has(F2) push(F2: H -> I, #8) else wait(#4)	wait(#8)	sleep	sleep	sleep
Channel 211	sleep	wait(#9)	if has(F3) push(F3: C -> D, #9) else pull(F7: B -> C, #9)	wait(#9)	sleep	wait(#5)	if has(F2) push(F2: G -> H, #5) else pull(F2: F -> G, #5)	if has(F2) push(F2: H -> I, #9) else wait(#5)	wait(#9)	sleep	sleep	sleep
Channel 212	sleep	if has(F7) push(F7: B -> C, #0)	wait(#0)	if has(F3) push(F3: D -> E, #2)	wait(#2)	sleep	if has(F2) push(F2: G -> H, #6)	wait(#6)	sleep	sleep	sleep	sleep
Channel 213	sleep	if has(F9) push(F9: B -> C, #1)	wait(#1)	wait(#8)	if has(F3) push(F3: E -> J, #8) else pull(F3: D -> E, #8)	sleep	sleep	if has(F2) push(F2: H -> I, #0)	wait(#0)	wait(#8)	sleep	sleep
Channel 214	sleep	if has(F9) push(F9: B -> C, #2)	wait(#2)	wait(#9)	if has(F3) push(F3: E -> J, #9) else pull(F3: D -> E, #9)	sleep	sleep	sleep	sleep	if has(F3) push(F3: J -> K, #2) else wait(#9)	wait(#2)	sleep
Channel 215	sleep	if has(F9) push(F9: B -> C, #3)	wait(#3)	wait(#0)	if has(F3) push(F3: E -> J, #0) else pull(F3: D -> E, #0)	sleep	sleep	sleep	sleep	if has(F3) push(F3: J -> K, #3) else wait(#0)	if has(F3) push(F3: K -> L, #3) else wait(#3)	wait(#3)
Channel 216	sleep	sleep	if has(F7) push(F7: C -> D, #8)	wait(#8)	wait(#4)	sleep	sleep	sleep	sleep	if has(F3) push(F3: J -> K, #4) else pull(F3: E -> J, #4)	if has(F3) push(F3: K -> L, #4) else wait(#4)	wait(#4)
Channel 217	sleep	sleep	wait(#9)	if has(F7) push(F7: D -> E, #9) else pull(F7: C -> D, #9)	wait(#9)	sleep	sleep	sleep	sleep	wait(#5)	if has(F3) push(F3: K -> L, #5) else pull(F3: J -> K, #5)	wait(#5)
Channel 218	sleep	sleep	wait(#0)	if has(F7) push(F7: D -> E, #0) else pull(F7: C -> D, #0)	wait(#0)	sleep	sleep	sleep	sleep	if has(F3) push(F3: J -> K, #6)	wait(#6)	sleep
Channel 219	sleep	sleep	wait(#1)	if has(F7) push(F7: D -> E, #1) else pull(F7: C -> D, #1)	wait(#1)	sleep	sleep	sleep	sleep	sleep	if has(F3) push(F3: K -> L, #7)	wait(#7)
Channel 220	sleep	if has(F1) push(F1: B -> C, #4)	wait(#4)	if has(F7) push(F7: D -> E, #2)	wait(#2)	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 221	sleep	wait(#5)	if has(F1) push(F1: C -> D, #5) else pull(F1: B -> C, #5)	wait(#5)	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 222	sleep	wait(#6)	if has(F1) push(F1: C -> D, #6) else pull(F1: B -> C, #6)	wait(#6)	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 223	sleep	sleep	if has(F1) push(F1: C -> D, #7)	wait(#7)	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 224	sleep	sleep	if has(F8) push(F8: C -> D, #8)	wait(#8)	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 225	if has(F4) push(F4: A -> B, #0)	wait(#0)	wait(#1)	if has(F8) push(F8: D -> E, #1) else pull(F8: C -> D, #1)	wait(#1)	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 226	wait(#8)	if has(F4) push(F4: B -> C, #8) else pull(F4: A -> B, #8)	wait(#8)	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 227	wait(#9)	if has(F4) push(F4: B -> C, #9) else pull(F4: A -> B, #9)	if has(F4) push(F4: C -> D, #0) else wait(#9)	wait(#0)	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 228	sleep	wait(#1)	if has(F4) push(F4: C -> D, #1) else pull(F4: B -> C, #1)	if has(F4) push(F4: D -> E, #8) else wait(#1)	wait(#8)	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 229	sleep	wait(#2)	if has(F4) push(F4: C -> D, #2) else pull(F4: B -> C, #2)	if has(F4) push(F4: D -> E, #9) else wait(#2)	if has(F4) push(F4: E -> J, #4) else wait(#9)	sleep	sleep	sleep	sleep	wait(#4)	sleep	sleep
Channel 230	if has(F5) push(F5: A -> B, #5)	wait(#5)	wait(#0)	if has(F4) push(F4: D -> E, #0) else pull(F4: C -> D, #0)	if has(F4) push(F4: E -> J, #5) else wait(#0)	sleep	sleep	sleep	sleep	if has(F4) push(F4: J -> K, #0) else wait(#5)	wait(#0)	sleep
Channel 231	if has(F5) push(F5: A -> B, #6)	wait(#6)	wait(#1)	if has(F4) push(F4: D -> E, #1) else pull(F4: C -> D, #1)	if has(F4) push(F4: E -> J, #6) else wait(#1)	sleep	sleep	sleep	sleep	if has(F4) push(F4: J -> K, #1) else wait(#6)	if has(F4) push(F4: K -> L, #1) else wait(#1)	wait(#1)
Channel 232	if has(F5) push(F5: A -> B, #7)	wait(#7)	sleep	wait(#7)	if has(F4) push(F4: E -> J, #7) else pull(F4: D -> E, #7)	sleep	sleep	sleep	sleep	if has(F4) push(F4: J -> K, #2) else wait(#7)	if has(F4) push(F4: K -> L, #2) else wait(#2)	wait(#2)
Channel 233	sleep	if has(F5) push(F5: B -> C, #2)	wait(#2)	wait(#8)	if has(F4) push(F4: E -> J, #8) else pull(F4: D -> E, #8)	sleep	sleep	sleep	sleep	if has(F4) push(F4: J -> K, #3) else wait(#8)	if has(F4) push(F4: K -> L, #3) else wait(#3)	wait(#3)
Channel 234	sleep	wait(#9)	if has(F5) push(F5: C -> D, #9) else pull(F5: B -> C, #9)	wait(#9)	wait(#4)	sleep	sleep	sleep	sleep	if has(F4) push(F4: J -> K, #4) else pull(F4: E -> J, #4)	if has(F4) push(F4: K -> L, #4) else wait(#4)	wait(#4)
Channel 235	sleep	wait(#0)	if has(F5) push(F5: C -> D, #0) else pull(F5: B -> C, #0)	if has(F5) push(F5: D -> E, #6) else wait(#0)	wait(#6)	sleep	sleep	sleep	sleep	if has(F4) push(F4: J -> K, #5)	wait(#5)	sleep
Channel 236	sleep	wait(#1)	if has(F5) push(F5: C -> D, #1) else pull(F5: B -> C, #1)	if has(F5) push(F5: D -> E, #7) else wait(#1)	wait(#7)	sleep	sleep	sleep	sleep	sleep	if has(F4) push(F4: K -> L, #6)	wait(#6)
Channel 237	sleep	sleep	wait(#8)	if has(F5) push(F5: D -> E, #8) else pull(F5: C -> D, #8)	wait(#8)	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 238	sleep	if has(F6) push(F6: B -> C, #5)	wait(#5)	if has(F5) push(F5: D -> E, #9)	wait(#9)	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 239	sleep	wait(#7)	if has(F6) push(F6: C -> D, #7) else pull(F6: B -> C, #7)	wait(#7)	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 240	sleep	if has(F1) push(F1: B -> C, #7)	wait(#7)	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 241	sleep	wait(#8)	if has(F1) push(F1: C -> D, #8) else pull(F1: B -> C, #8)	wait(#8)	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 242	sleep	wait(#9)	if has(F1) push(F1: C -> D, #9) else pull(F1: B -> C, #9)	wait(#9)	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 243	sleep	sleep	if has(F1) push(F1: C -> D, #0)	wait(#0)	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 244	sleep	wait(#8)	if has(F6) push(F6: C -> D, #8) else pull(F6: B -> C, #8)	wait(#8)	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 245	sleep	sleep	if has(F6) push(F6: C -> D, #9)	wait(#9)	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 246	sleep	sleep	wait(#2)	if has(F8) push(F8: D -> E, #2) else pull(F8: C -> D, #2)	if has(F8) push(F8: E -> F, #0) else wait(#2)	wait(#0)	sleep	sleep	sleep	sleep	sleep	sleep
Channel 247	sleep	if has(F9) push(F9: B -> C, #4)	wait(#4)	wait(#1)	if has(F8) push(F8: E -> F, #1) else pull(F8: D -> E, #1)	if has(F8) push(F8: F -> G, #1) else wait(#1)	wait(#1)	sleep	sleep	sleep	sleep	sleep
Channel 248	sleep	sleep	sleep	wait(#2)	if has(F8) push(F8: E -> F, #2) else pull(F8: D -> E, #2)	if has(F8) push(F8: F -> G, #2) else wait(#2)	if has(F8) push(F8: G -> H, #2) else wait(#2)	wait(#2)	sleep	sleep	sleep	sleep
Channel 249	sleep	sleep	if has(F9) push(F9: C -> D, #1)	wait(#1)	wait(#3)	if has(F8) push(F8: F -> G, #3) else pull(F8: E -> F, #3)	if has(F8) push(F8: G -> H, #3) else wait(#3)	if has(F8) push(F8: H -> I, #3) else wait(#3)	wait(#3)	sleep	sleep	sleep
Channel 250	sleep	sleep	if has(F2) push(F2: C -> D, #2)	wait(#2)	wait(#4)	if has(F8) push(F8: F -> G, #4) else pull(F8: E -> F, #4)	if has(F8) push(F8: G -> H, #4) else wait(#4)	if has(F8) push(F8: H -> I, #4) else wait(#4)	wait(#4)	sleep	sleep	sleep
Channel 251	sleep	sleep	wait(#1)	if has(F2) push(F2: D -> E, #1) else pull(F2: C -> D, #1)	wait(#1)	wait(#5)	if has(F8) push(F8: G -> H, #5) else pull(F8: F -> G, #5)	if has(F8) push(F8: H -> I, #5) else wait(#5)	wait(#5)	sleep	sleep	sleep
Channel 252	sleep	sleep	wait(#2)	if has(F2) push(F2: D -> E, #2) else pull(F2: C -> D, #2)	if has(F2) push(F2: E -> F, #7) else wait(#2)	wait(#7)	if has(F8) push(F8: G -> H, #6)	wait(#6)	sleep	sleep	sleep	sleep
Channel 253	sleep	sleep	sleep	wait(#8)	if has(F2) push(F2: E -> F, #8) else pull(F2: D -> E, #8)	if has(F2) push(F2: F -> G, #6) else wait(#8)	wait(#6)	if has(F8) push(F8: H -> I, #7)	wait(#7)	sleep	sleep	sleep
Channel 254	sleep	sleep	sleep	wait(#9)	if has(F2) push(F2: E -> F, #9) else pull(F2: D -> E, #9)	if has(F2) push(F2: F -> G, #7) else wait(#9)	if has(F2) push(F2: G -> H, #7) else wait(#7)	wait(#7)	sleep	sleep	sleep	sleep
Channel 255	sleep	sleep	if has(F3) push(F3: C -> D, #0)	wait(#0)	wait(#8)	if has(F2) push(F2: F -> G, #8) else pull(F2: E -> F, #8)	if has(F2) push(F2: G -> H, #8) else wait(#8)	if has(F2) push(F2: H -> I, #1) else wait(#8)	wait(#1)	sleep	sleep	sleep
Channel 256	sleep	sleep	if has(F3) push(F3: C -> D, #1)	wait(#1)	wait(#9)	if has(F2) push(F2: F -> G, #9) else pull(F2: E -> F, #9)	if has(F2) push(F2: G -> H, #9) else wait(#9)	if has(F2) push(F2: H -> I, #2) else wait(#9)	wait(#2)	sleep	sleep	sleep
Channel 257	sleep	sleep	if has(F3) push(F3: C -> D, #2)	wait(#2)	sleep	wait(#0)	if has(F2) push(F2: G -> H, #0) else pull(F2: F -> G, #0)	if has(F2) push(F2: H -> I, #3) else wait(#0)	wait(#3)	sleep	sleep	sleep
Channel 258	sleep	sleep	sleep	if has(F3) push(F3: D -> E, #6)	wait(#6)	sleep	if has(F2) push(F2: G -> H, #1)	wait(#1)	sleep	sleep	sleep	sleep
Channel 259	sleep	sleep	sleep	wait(#2)	if has(F3) push(F3: E -> J, #2) else pull(F3: D -> E, #2)	sleep	sleep	if has(F2) push(F2: H -> I, #4)	wait(#4)	wait(#2)	sleep	sleep
Channel 260	sleep	if has(F1) push(F1: B -> C, #0)	wait(#0)	wait(#3)	if has(F3) push(F3: E -> J, #3) else pull(F3: D -> E, #3)	sleep	sleep	sleep	sleep	if has(F3) push(F3: J -> K, #7) else wait(#3)	wait(#7)	sleep
Channel 261	sleep	wait(#1)	if has(F1) push(F1: C -> D, #1) else pull(F1: B -> C, #1)	wait(#1)	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 262	sleep	wait(#2)	if has(F1) push(F1: C -> D, #2) else pull(F1: B -> C, #2)	wait(#2)	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 263	sleep	sleep	if has(F1) push(F1: C -> D, #3)	wait(#3)	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 264	sleep	sleep	sleep	wait(#4)	if has(F3) push(F3: E -> J, #4) else pull(F3: D -> E, #4)	sleep	sleep	sleep	sleep	if has(F3) push(F3: J -> K, #8) else wait(#4)	if has(F3) push(F3: K -> L, #8) else wait(#8)	wait(#8)
Channel 265	sleep	sleep	if has(F9) push(F9: C -> D, #2)	wait(#2)	wait(#9)	sleep	sleep	sleep	sleep	if has(F3) push(F3: J -> K, #9) else pull(F3: E -> J, #9)	if has(F3) push(F3: K -> L, #9) else wait(#9)	wait(#9)
Channel 266	sleep	sleep	if has(F9) push(F9: C -> D, #3)	wait(#3)	sleep	sleep	sleep	sleep	sleep	wait(#0)	if has(F3) push(F3: K -> L, #0) else pull(F3: J -> K, #0)	wait(#0)
Channel 267	sleep	sleep	if has(F9) push(F9: C -> D, #4)	wait(#4)	sleep	sleep	sleep	sleep	sleep	if has(F3) push(F3: J -> K, #1)	wait(#1)	sleep
Channel 268	sleep	sleep	if has(F9) push(F9: C -> D, #5)	wait(#5)	sleep	sleep	sleep	sleep	sleep	sleep	if has(F3) push(F3: K -> L, #2)	wait(#2)
Channel 269	sleep	sleep	sleep	if has(F9) push(F9: D -> E, #7)	wait(#7)	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 270	sleep	sleep	sleep	wait(#8)	if has(F9) push(F9: E -> J, #8) else pull(F9: D -> E, #8)	sleep	sleep	sleep	sleep	wait(#8)	sleep	sleep
Channel 271	sleep	sleep	sleep	wait(#9)	if has(F9) push(F9: E -> J, #9) else pull(F9: D -> E, #9)	sleep	sleep	sleep	sleep	if has(F9) push(F9: J -> K, #9) else wait(#9)	wait(#9)	sleep
Channel 272	sleep	sleep	sleep	wait(#0)	if has(F9) push(F9: E -> J, #0) else pull(F9: D -> E, #0)	sleep	sleep	sleep	sleep	if has(F9) push(F9: J -> K, #0) else wait(#0)	if has(F9) push(F9: K -> L, #0) else wait(#0)	wait(#0)
Channel 273	sleep	sleep	sleep	wait(#1)	if has(F9) push(F9: E -> J, #1) else pull(F9: D -> E, #1)	sleep	sleep	sleep	sleep	if has(F9) push(F9: J -> K, #1) else wait(#1)	if has(F9) push(F9: K -> L, #1) else wait(#1)	wait(#1)
Channel 274	sleep	sleep	sleep	wait(#2)	if has(F9) push(F9: E -> J, #2) else pull(F9: D -> E, #2)	sleep	sleep	sleep	sleep	if has(F9) push(F9: J -> K, #2) else wait(#2)	if has(F9) push(F9: K -> L, #2) else wait(#2)	wait(#2)
Channel 275	sleep	sleep	if has(F10) push(F10: C -> D, #3)	wait(#3)	wait(#3)	sleep	sleep	sleep	sleep	if has(F9) push(F9: J -> K, #3) else pull(F9: E -> J, #3)	if has(F9) push(F9: K -> L, #3) else wait(#3)	wait(#3)
Channel 276	sleep	sleep	wait(#1)	if has(F10) push(F10: D -> E, #1) else pull(F10: C -> D, #1)	wait(#1)	sleep	sleep	sleep	sleep	if has(F9) push(F9: J -> K, #4)	wait(#4)	sleep
Channel 277	sleep	sleep	wait(#2)	if has(F10) push(F10: D -> E, #2) else pull(F10: C -> D, #2)	if has(F10) push(F10: E -> J, #3) else wait(#2)	sleep	sleep	sleep	sleep	wait(#3)	if has(F9) push(F9: K -> L, #5)	wait(#5)
Channel 278	sleep	sleep	sleep	wait(#4)	if has(F10) push(F10: E -> J, #4) else pull(F10: D -> E, #4)	sleep	sleep	sleep	sleep	if has(F10) push(F10: J -> K, #6) else wait(#4)	wait(#6)	sleep
Channel 279	sleep	sleep	sleep	wait(#5)	if has(F10) push(F10: E -> J, #5) else pull(F10: D -> E, #5)	sleep	sleep	sleep	sleep	if has(F10) push(F10: J -> K, #7) else wait(#5)	if has(F10) push(F10: K -> L, #7) else wait(#7)	wait(#7)
Channel 280	sleep	if has(F1) push(F1: B -> C, #3)	wait(#3)	sleep	wait(#8)	sleep	sleep	sleep	sleep	if has(F10) push(F10: J -> K, #8) else pull(F10: E -> J, #8)	if has(F10) push(F10: K -> L, #8) else wait(#8)	wait(#8)
Channel 281	sleep	wait(#4)	if has(F1) push(F1: C -> D, #4) else pull(F1: B -> C, #4)	wait(#4)	sleep	sleep	sleep	sleep	sleep	wait(#9)	if has(F10) push(F10: K -> L, #9) else pull(F10: J -> K, #9)	wait(#9)
Channel 282	sleep	wait(#5)	if has(F1) push(F1: C -> D, #5) else pull(F1: B -> C, #5)	wait(#5)	sleep	sleep	sleep	sleep	sleep	if has(F10) push(F10: J -> K, #0)	wait(#0)	sleep
Channel 283	sleep	sleep	if has(F1) push(F1: C -> D, #6)	wait(#6)	sleep	sleep	sleep	sleep	sleep	sleep	if has(F10) push(F10: K -> L, #1)	wait(#1)
Channel 284	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 285	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 286	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 287	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 288	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 289	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 290	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 291	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 292	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 293	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 294	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 295	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 296	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 297	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 298	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Channel 299	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep	sleep
Conflict Status: Conflicts exist