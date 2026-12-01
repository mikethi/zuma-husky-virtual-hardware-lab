# EDN CHANGE HISTORY

30d7e787c 2024-04-02T00:58:01+02:00 Michael Munday Add the project name to the copyright header
7aa9352a8 2023-02-22T11:17:49-08:00 Cindy Chen [fpv/edn] Fix sec_cm failures
04af4e614 2022-11-25T14:12:16+01:00 Marno van der Maas [edn] Add extra stable error state assert
338059ec6 2022-11-25T14:12:16+01:00 Marno van der Maas [edn] Improve FSM behavior
1aee37b1f 2022-11-14T14:29:44-08:00 Cindy Chen [rtl/edn] Move local_escalate_i and edn_enable_i out of case statement
d57225bfd 2022-11-10T11:09:36-08:00 Cindy Chen [rtl] EDN remove unreachable logic
6cc5b0775 2022-10-31T13:34:56-07:00 Timothy Chen [edn] Minor fixes
223d918d4 2022-10-31T10:54:21-07:00 Timothy Chen [edn] Address possible 0-entropy on disable
c59157406 2022-03-30T09:27:47-07:00 Michael Schaffner [all] Introduce sparse FSM macro
72e83f01d 2022-01-29T15:11:10-06:00 Mark Branstad [edn/rtl] D2S review updates
da2e6c82b 2022-01-24T11:46:16-06:00 Mark Branstad [entropy complex/security] countermeasure lists and labels updated
d5c2d7f97 2021-12-03T09:24:36-08:00 Timothy Chen [edn / csrng / entropy_src] swap to dv streamlined sparse_fsm
b53da4bc4 2021-04-22T09:42:01+02:00 Mark Branstad [edn/rtl] halt function
910c2deb0 2021-03-26T12:24:43Z Rupert Swarbrick Remove executable bit from SV files
1692150c7 2021-03-22T09:39:16-07:00 Mark Branstad [edn/rtl] removing unneeded TODO
1e7fa2eb5 2021-02-19T09:55:49-08:00 Mark Branstad [edn/rtl] added fatal alert signal
c60393def 2021-01-14T23:14:50Z Philipp Wagner Cleanup: Remove executable bits from source files
4833f6179 2020-12-15T11:41:35-08:00 Mark Branstad [edn/rtl] endpoint hold data for async requestors
b6acfab14 2020-11-13T14:07:51+01:00 Mark Branstad [edn/rtl] non-auto gen rtl added
de6e47940 2020-11-05T15:34:56-08:00 Mark Branstad [entropy_src/rtl] IO changes updated
aace53c2d 2020-10-15T19:57:02+02:00 Mark Branstad [entropy_src/rtl] fix for dv sanity test
975eadb68 2024-06-06T10:55:20+02:00 Hakim Filali [edn/rtl] Fix bugs for SW and HW cmd status interface
7c92d49f7 2024-05-14T11:31:20+02:00 Pirmin Vogel [edn/rtl] Fix Verilator lint errors and warnings
53868edd8 2024-05-14T11:31:20+02:00 Pirmin Vogel [edn/rtl] Make Error main SM state terminal again
30d7e787c 2024-04-02T00:58:01+02:00 Michael Munday Add the project name to the copyright header
747d894bc 2024-02-12T23:42:22+01:00 Hakim Filali [edn/rtl] Assign signals to the new hw_cmd_sts register
96c75dc00 2024-02-12T23:42:22+01:00 Hakim Filali [edn/rtl] Enter recoverable alert state when error is received from CSRNG
75df0aeca 2024-02-05T09:07:40+01:00 Hakim Filali [edn/rtl] Handle backpressure from CSRNG without an output FIFO
a97410824 2024-01-22T13:46:08+01:00 Hakim Filali [edn/rtl] Change sw_cmd_sts register
a47ee96ce 2024-01-18T22:39:51+01:00 Hakim Filali [edn] Add transition to SW mode after boot sequence is done
deed3d7fe 2024-01-18T22:39:51+01:00 Hakim Filali [edn/rtl] Set sw_cmd_valid_o to high in sw mode and during auto instantiate
99acbee56 2024-01-18T22:39:28+01:00 Hakim Filali [edn] Reset auto cmd FIFOs when EDN is disabled
7aa9352a8 2023-02-22T11:17:49-08:00 Cindy Chen [fpv/edn] Fix sec_cm failures
bad029c9c 2023-01-17T10:03:54-08:00 Timothy Chen [edn] Disallow software command writes when in auto mode
04af4e614 2022-11-25T14:12:16+01:00 Marno van der Maas [edn] Add extra stable error state assert
338059ec6 2022-11-25T14:12:16+01:00 Marno van der Maas [edn] Improve FSM behavior
1aee37b1f 2022-11-14T14:29:44-08:00 Cindy Chen [rtl/edn] Move local_escalate_i and edn_enable_i out of case statement
487acd17c 2022-11-08T17:44:32-08:00 Cindy Chen [fpv/edn] Fix EDN FPV errors
29be573fb 2022-11-03T13:23:45-07:00 Steve Nelson [edn/dv] Disable test
98b4cad5f 2022-08-24T13:35:19-05:00 Steve Nelson [csrng/edn/rtl] Ensure enable/local_escalate in every state in main fsms
6bfb219da 2022-06-17T13:21:26-05:00 Mark Branstad [edn/rtl] check enable in edn main fsm
c59157406 2022-03-30T09:27:47-07:00 Michael Schaffner [all] Introduce sparse FSM macro
93d120cbf 2022-02-19T16:30:44-06:00 Mark Branstad [edn/rtl/doc] Update doc and debug state machine reg
7fb8d6a6a 2022-02-09T08:31:54-06:00 Mark Branstad [edn/rtl] Add fix for auto req mode
e87d92e0e 2022-02-07T14:55:08-06:00 Mark Branstad [edn/rtl] Add filter to cmd_req_done status
72e83f01d 2022-01-29T15:11:10-06:00 Mark Branstad [edn/rtl] D2S review updates
33007788c 2022-01-25T16:59:08-06:00 Mark Branstad [edn/rtl] Fix for boot req mode
da2e6c82b 2022-01-24T11:46:16-06:00 Mark Branstad [entropy complex/security] countermeasure lists and labels updated
a3a0896b8 2022-01-13T08:56:31-06:00 Mark Branstad [edn/rtl] simply programming for auto_req_mode
d5c2d7f97 2021-12-03T09:24:36-08:00 Timothy Chen [edn / csrng / entropy_src] swap to dv streamlined sparse_fsm
1e7fa2eb5 2021-02-19T09:55:49-08:00 Mark Branstad [edn/rtl] added fatal alert signal
c60393def 2021-01-14T23:14:50Z Philipp Wagner Cleanup: Remove executable bits from source files
b6acfab14 2020-11-13T14:07:51+01:00 Mark Branstad [edn/rtl] non-auto gen rtl added
