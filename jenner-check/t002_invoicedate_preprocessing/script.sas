/* Adapted from:
   "00000066655-Ray Anthony Pranoto UAS IS429 BDA Even Lab 2023-2024/UAS_IS429_ BDA_PLAN STEP.sas"

   The original file is a CASL ("session server;") script that drives three
   separate DATA steps against a live CAS session, each one submitted as a
   quoted `code=` string argument to `dataStep.runCode`, reading and writing
   the same intermediate CAS table under the student's own
   CASUSER(ray.anthony@student.umn.ac.id) caslib. That control flow only
   makes sense against a running CAS server.

   The three DATA step bodies themselves, however, are ordinary SAS and are
   reproduced below verbatim in the same order, chained into one standalone
   DATA step against a plain WORK library table instead of three separate
   CAS table round-trips:
     1) parse the raw "Invoice Date" text column into a real SAS date via
        INPUT(..., ANYDTDTE9.), keeping only rows where it parsed
        (source dataStep.runCode #1),
     2) drop the intermediate text column and Retailer ID
        (source dataStep.runCode #2),
     3) derive month_year via INTNX('year', InvoiceDate, 0, 'B')
        (source dataStep.runCode #3).
   This is exactly the preprocessing the repo's own
   "UAS_IS429_BDA_STEP PLAN (Setelah di preprocessing).csv" (Sales_Level
   analysis input) documents as its output shape: InvoiceDate parsed,
   Retailer ID dropped, month_year added.
*/

data work.sales_data_new;
    length
       InvoiceDate1 $10
       InvoiceDate  8
    ;
    format
        InvoiceDate1 $10.
        InvoiceDate  NLDATE20.
    ;

    /* Set the input set */
    set work.sales_data (rename=('Invoice Date'n = InvoiceDate1));

    /* BEGIN statement_5b9646b5_bd31_41ab_b009_981ed56daa19 convert_column */
    InvoiceDate = INPUT(strip(InvoiceDate1), ANYDTDTE9.);
    /* END statement_5b9646b5_bd31_41ab_b009_981ed56daa19 convert_column */

    /* BEGIN statement 799e68a5_67e9_40f3_85af_5f4b8f2182b3 simple_filter */
    if
        ^missing(InvoiceDate)
        ;
    /* END statement 799e68a5_67e9_40f3_85af_5f4b8f2182b3 simple_filter */

    /* Set the input set (2nd data step: drop intermediate columns) */
    drop InvoiceDate1 'Retailer ID'n;

    /* Extract month and year (3rd data step) */
    month_year = intnx('year', InvoiceDate, 0, 'B');
    format month_year monyy7.;
run;

title "Sales data after InvoiceDate preprocessing (parse + drop + month_year)";
proc print data=work.sales_data_new noobs;
  var Retailer InvoiceDate month_year Region Product 'Total Sales'n Sales_Level;
run;
title;

proc means data=work.sales_data_new n nmiss;
  var InvoiceDate;
  title "InvoiceDate parse coverage after the filter step";
run;
title;
