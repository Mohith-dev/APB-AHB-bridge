i made a change , lets see if it works 

you dont need a sequencer if you are going to do blocking execution of the sequences , the sequencer jobs comes when multiple sequences are alive , when you do blockign execution there is no competition for scheduling , so no arbitration needed 

fork
  test_1_seq.start(sqr);
  test_2_seq.start(sqr);
join_none


Arbitration happens when:
Multiple sequences are alive
They are competing for the same sequencer
They try to send items at overlapping times