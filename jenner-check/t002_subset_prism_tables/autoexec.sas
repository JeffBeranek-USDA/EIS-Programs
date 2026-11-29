/* cap input rows for the captured run */
options obs=100;
/* mock stand-ins for the PRISM tables the script subsets (no database is reachable) */
libname mock '.';
data work.seed;
  length Array_name $8 User_id $8;
  input Survey_key Item_code Module_number Flag_number Document_number Array_name $ User_id $;
  datalines;
172 9919 20 1 1 LVSKPRDV andeed
166 9919 405 1 1 LVSKCURV bailje
152 1 20 1 1 OTHER smittr
163 1 20 1 1 LVSKPRDV smittr
163 2 405 2 2 LVSKCURV apodma
138 3 20 1 1 X smittr
138 3 770 1 1 X beraje
146 4 20 1 1 X smittr
;
run;
%macro mk(t);
  data mock.&t; set work.seed; run;
%mend;
%mk(Varname_section) %mk(Var_name) %mk(Module) %mk(Categorical)
%mk(Questionnaire_section) %mk(Questionnaire) %mk(Questionnaire_state)
%mk(Edit_name) %mk(Edit_parm) %mk(Flag_definition) %mk(Flag_varname)
%mk(DLT_definition) %mk(DLT_rule) %mk(Array_definition) %mk(Test_deck)
%mk(PRD_rule) %mk(PRD_rule_detail_item) %mk(System_info) %mk(User_access)
