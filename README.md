# AI-rent-analysis
In this project using ai and data analysis tool to analyze data for rent of bhk flat in India

**Project Overview**
A rent analytics project using house rent prices of metropolitan cities in India the dataset ( ~2 lakh houses) to uncover price of house across India. main columns are city, locality, layout type, price and area . In this project I use Perplexity, Gemini, SQL, Tableau.

## key insight
overall performance , average rent per square foot by city are :-
1  Mumbai           966.0 sqft
2  Delhi           2078.0 sqft
3  Pune            1050.0 sqft
4  Bangalore       1162.0 sqft 
5  Kolkata         1083.0 sqft
6  Chennai         1191.0 sqft
7  Hyderabad       1241.0 sqft
8  Ahmedabad       1642.0 sqft

top 10 most expensive area are :-
1    Tilak Marg         Delhi   2749666.67
2    Chanakya Puri      Delhi   2400000.00
3    Aurungzeb Road     Delhi   1914300.00
4    India Gate         Delhi   1889800.00
5    Sunder Vihar       Delhi   1546000.00
6    Malcha Marg        Delhi   1436777.78
7    Prithviraj Road    Delhi   1147444.44
8    Lodhi Road         Delhi   1050000.00
9    Kemps Corner       Mumbai  600000.00
10   Radhe Mohan Drive  Delhi   600000.00

 **Tools & Workflow**
Kaggle : use For Database .
perplexity : Data cleansing and correction .
Gemini : For cross-checking code and error management .
SQL: Wrote 5 analytical queries (status_update.sql) 1. Average rent by city using Group by, 2. Number of listings per BHK type using Count,3. The 10 most expensive are  using Order by & Limit , 4. Rent ranking within each city , using a window function (Rank()) and 5. Average rent per square feet .
Tableau: Built an interactive 1-page executive dashboard (Rent analysis dashboard.twb) with bar chart of average rent, pie chart for listing by BHK and rent vs size scatter analysis.
