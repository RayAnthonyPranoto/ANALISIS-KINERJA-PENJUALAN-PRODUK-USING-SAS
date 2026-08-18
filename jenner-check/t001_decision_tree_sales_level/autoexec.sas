/* cap input rows for the captured run */
options obs=100;

/* options statement carried over from the source file's own header comment
   ("The options statement below should be placed before the data step when
   submitting this code."), unchanged from the original:
   Decision tree - Sales_Level 1.sas */
options VALIDMEMNAME=EXTEND VALIDVARNAME=ANY;

/* Sample rows shaped like sales_data (Sebelum Di preprocessing).csv from the
   repo (Retailer, Region, State, City, Product, Price per Unit, Units Sold,
   Total Sales, Operating Profit, Sales Method, Sales_Level) -- aggregate
   retail sales rows, representative of the value ranges in that file, built
   to exercise several different branches/leaves of the decision tree below
   (both the High and Low Sales_Level outcomes, and both the 'Total Sales'
   and 'Units Sold' / 'Price per Unit' split paths). No file upload needed:
   this is inline DATALINES, not the repo's original CSV.
*/
data work.sales_sample;
  length Retailer $20 Region $10 State $20 City $20 Product $30
         Sales_Method $10 Sales_Level $4;
  input Retailer $ Region $ State $ City $ Product $
        Price_per_Unit Units_Sold Total_Sales Operating_Profit
        Sales_Method $ Sales_Level $;
  rename Price_per_Unit  = 'Price per Unit'n
         Units_Sold      = 'Units Sold'n
         Total_Sales     = 'Total Sales'n
         Operating_Profit= 'Operating Profit'n
         Sales_Method    = 'Sales Method'n;
  datalines;
Walmart Southeast Florida Orlando WomensApparel 103.0 218 22454 1257.0 Online High
WestGear South Louisiana NewOrleans WomensApparel 103.0 163 16789 806.0 Online Low
SportsDirect South Alabama Birmingham MensStreetFootwear 10.0 700 7000 3150.0 Outlet Low
SportsDirect South Alabama Birmingham WomensStreetFootwear 15.0 575 8625 3881.0 Outlet High
FootLocker Northeast NewYork NewYork MensStreetFootwear 44.0 434 19096 993.0 Outlet High
WestGear Midwest Missouri StLouis WomensStreetFootwear 15.0 425 6375 2231.0 In-store Low
Amazon Midwest Ohio Columbus WomensStreetFootwear 20.0 425 8500 3400.0 Online Low
Walmart South Arkansas LittleRock WomensApparel 20.0 425 8500 3400.0 Online Low
Walmart Northeast NewYork NewYork MensStreetFootwear 48.0 420 20160 1129.0 Outlet High
Kohls West California LosAngeles MensAthleticFootwear 55.0 300 16500 6600.0 In-store High
Kohls West California LosAngeles WomensAthleticFootwear 65.0 90 5850 2000.0 In-store Low
FootLocker Southeast Georgia Atlanta MensApparel 30.0 120 3600 1200.0 Outlet Low
;
run;
