/* cap input rows for the captured run */
options obs=100;

/* Sample rows shaped like sales_data (Sebelum Di preprocessing).csv from the
   repo (Retailer, Retailer ID, Invoice Date, Region, State, City, Product,
   Price per Unit, Units Sold, Total Sales, Operating Profit, Sales Method,
   Sales_Level) -- aggregate retail sales rows, representative of the values
   in that file. Invoice Date is kept as raw text (m/d/yyyy, matching the
   source CSV), including one row with a blank date so the filter step in
   script.sas has something real to drop, same as it would against the
   original data. Inline DATALINES, not the repo's original CSV.
*/
data work.sales_data;
  length Retailer $20 'Retailer ID'n 8 'Invoice Date'n $10 Region $10
         State $20 City $20 Product $30 Sales_Method $10 Sales_Level $4;
  input Retailer $ 'Retailer ID'n 'Invoice Date'n $ Region $ State $ City $
        Product $ Price_per_Unit Units_Sold Total_Sales Operating_Profit
        Sales_Method $ Sales_Level $;
  rename Price_per_Unit  = 'Price per Unit'n
         Units_Sold      = 'Units Sold'n
         Total_Sales     = 'Total Sales'n
         Operating_Profit= 'Operating Profit'n
         Sales_Method    = 'Sales Method'n;
  datalines;
Walmart 1128299 6/17/2021 Southeast Florida Orlando WomensApparel 103.0 218 22454 1257.0 Online High
WestGear 1128299 7/16/2021 South Louisiana NewOrleans WomensApparel 103.0 163 16789 806.0 Online Low
SportsDirect 1197831 8/25/2021 South Alabama Birmingham MensStreetFootwear 10.0 700 7000 3150.0 Outlet Low
SportsDirect 1197831 . South Alabama Birmingham WomensStreetFootwear 15.0 575 8625 3881.0 Outlet High
FootLocker 1185732 3/10/2020 Northeast NewYork NewYork MensStreetFootwear 44.0 434 19096 993.0 Outlet High
WestGear 1185732 1/11/2021 Midwest Missouri StLouis WomensStreetFootwear 15.0 425 6375 2231.0 In-store Low
Amazon 1185732 4/10/2021 Midwest Ohio Columbus WomensStreetFootwear 20.0 425 8500 3400.0 Online Low
Walmart 1197831 2/21/2021 South Arkansas LittleRock WomensApparel 20.0 425 8500 3400.0 Online Low
Walmart 1185732 5/3/2020 Northeast NewYork NewYork MensStreetFootwear 48.0 420 20160 1129.0 Outlet High
Kohls 1204531 9/2/2021 West California LosAngeles MensAthleticFootwear 55.0 300 16500 6600.0 In-store High
;
run;
