create database internationaldebtdbproject;
use internationaldebtdbproject;
create table all_countries_data(
  id int primary key identity(1,1),
  country_name varchar(100) not null,
  country_code varchar(100) not null,
  series_name text not null,
  ser_code varchar(50) not null,
  year int not null,
  debt decimal(20,4)
);
create table country_metadata(
  country_code varchar(100) primary key,
  long_name varchar(255),
  income_group varchar(100),
  region varchar(100),
  lending_category varchar(100),
  currency_unit varchar(100),
  Latest_population_census text not null,
  Latest_household_survey text not null,
  National_accounts_base_year text not null,
  system_of_National_Accounts text not null,
  SNA_price_valuation text not null,
  PPP_survey_years text not null,
  Balance_of_Payments_Manual_in_use text not null,
  External_debt_Reporting_status text not null,
  System_of_trade text not null,
  Government_Accounting_concept text not null,
  IMF_data_dissemination_standard text not null,
  Source_of_most_recent_Income_and_expenditure_data text not null,
  Latest_industrial_data text not null,
  Latest_trade_data text not null,
  Latest_water_withdrawal_data text not null,
  aplpha_code text not null,
  WB_code text not null,
  Table_Name text not null,
  Short_Name text not null,
);
select * from country_metadata;
create table country_series_metadata(
  id int primary key identity(1,1),
  type varchar(100),
  country_code varchar(100),
  series_code text not null,
  description text not null,
);
create table Footnote_metadata(
  id int primary key identity(1,1),
  type varchar(100),
  country_code varchar(255),
  series_code text not null,
  time_code varchar(20),
  description text not null,
);
create table series_metadata(
  code varchar(50),
  indicator_name text not null,
  short_definition text not null,
  long_definition text not null,
  source text not null,
  topic text not null,
  dataset varchar(255),
  periodicity varchar(255),
  aggregation_method varchar(255),
);
select * from series_metadata;