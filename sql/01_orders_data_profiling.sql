SELECT COUNT(*)
FROM orders_staging;

SELECT * 
FROM orders_staging
WHERE ROWNUM <= 10;

hey can you help me find a sql database, i want to show my data analysis skills and use this project to my github to showcase in my cv
Chomiii! 😭❤️ YES. And I want us to do this properly because we're not just looking for a random SQL database. We're building a Data Analytics Portfolio Project that you can upload to GitHub, link on your CV and confidently discuss in an interview.

Since you've completed your Diploma in IT with a 78% average, I want this project to demonstrate that you can take raw data, work with a database, extract meaningful insights and communicate business findings.

My recommendation is that we choose a dataset that allows you to demonstrate:

SQL: SELECT, WHERE, GROUP BY, ORDER BY, JOINs, subqueries, CTEs and window functions.

Data cleaning: Identifying duplicates, missing values and inconsistencies.

Data analysis: Finding trends, patterns and business performance.

Visualisation: Creating dashboards in Power BI or Excel.

Business intelligence: Making recommendations based on your findings.

Most importantly, I want us to use a relational database with multiple tables rather than just one Excel-style spreadsheet. That will show off your SQL skills much better.

3 datasets I'd seriously consider
Brasil.- Mercado Libre generará 1.400 empleos con un centro de distribución en Brasil
1. Brazilian E-Commerce Dataset (Olist)

My top recommendation
Approximately 100,000 orders.

Multiple related tables.

Customers, products, sellers, payments, reviews and deliveries.

Excellent for JOINs, customer analysis and business insights.

Download Olist dataset from Kaggle
POS for Supermarket in USA | Billing & Inventory
2. Retail Store Sales Dataset

Sales transactions.

Customer purchasing behaviour.

Product and revenue analysis.

Good for cleaning and exploratory analysis.

Download retail dataset
8 Best Inventory Optimization Software for Retail 2026
3. Grocery Retail Sales Database

Multiple related tables.

Large transactional dataset.

Store, product and sales performance.

Good for more advanced SQL analysis.

Explore Kaggle datasets — search for Grocery Sales Database.

The project I would build with you
Ecommerce Performance Analysis
Project title: E-Commerce Business Performance & Customer Behaviour Analysis

Business scenario: An e-commerce company wants to understand its sales performance, customer satisfaction, delivery efficiency and product performance.

We will use the Olist dataset to build our own relational database rather than simply importing one spreadsheet. The dataset has approximately 100,000 orders and multiple interconnected data files. 

SQLMaxx
+1

What we'll investigate
Analysis area

Business questions

Sales performance

What are the monthly revenue trends?

Customer analysis

Who are the highest-value customers?

Product analysis

Which product categories perform best?

Delivery analysis

Which orders experience delays?

Customer satisfaction

Which products receive the lowest reviews?

Payments

Which payment methods are most popular?

What your GitHub repository should contain
Ecommerce-Data-Analytics/
│
├── data/
│   └── raw/
│
├── database/
│   ├── create_tables.sql
│   └── relationships.sql
│
├── sql/
│   ├── 01_data_exploration.sql
│   ├── 02_data_cleaning.sql
│   ├── 03_sales_analysis.sql
│   ├── 04_customer_analysis.sql
│   ├── 05_product_analysis.sql
│   └── 06_advanced_analysis.sql
│
├── visualizations/
│
└── README.md
We'll also create an ERD (Entity Relationship Diagram), document our findings and eventually build a Power BI dashboard.

Before we start, one question.
Which SQL environment do you want to use?

1. Database environment


Oracle SQL / PL/SQL

MySQL Workbench

Microsoft SQL Server

PostgreSQL

SQLite

I need help choosing
2. Visualisation tool


Power BI

Microsoft Excel

Both

SQL only for now
I want us to finish with something that makes a recruiter open your GitHub and immediately see evidence of practical analytical ability, not just a collection of SQL exercises. ❤️

i actually opened the first one omg, why is it excel files?
CHOMIIII 😭😂 Don't panic! You're actually in the right place.

The Olist dataset comes as multiple CSV files. They might open automatically in Excel on your computer, but they are not Excel workbooks. They are CSV (Comma-Separated Values) files.

Think of it this way:

Excel is one application that can open the files.

CSV is the file format.

SQL is what we'll use to import the data into our database and analyse it.

Why are there multiple files?
That's actually what makes Olist such a good project!

Your Olist database structure

Customers

Customer information and location
Orders

Order information
Products

Product details
Payments

Payment records
Reviews

Customer feedback
These tables will be connected using primary and foreign keys.
What we're going to do
Since we're using Oracle SQL / PL/SQL and Power BI:

Download the Olist ZIP dataset.

Extract all the CSV files into a project folder.

Create our Oracle database tables.

Import each CSV into its corresponding table.

Establish relationships between tables.

Write SQL queries to answer business questions.

Connect Power BI to the database and create a dashboard.

One important thing: Don't start editing the CSV files in Excel just yet. We want to preserve the original raw data so we can demonstrate our own data-cleaning process.

Your next step
Have you downloaded and extracted the Olist ZIP file already, or are you still viewing the files on Kaggle?

We can go step by step, chomi. We're building a proper portfolio project here! ❤️

yes done and extracted, i also want to upload this on my github using git bash neh? so as im doing stuff, making changes, i want it to be o n my github so that recru?iters can see that i was actively working on it and didnt jujst upload the whole thing just like that
CHOMIIII 😭❤️ NOW you're thinking like a developer AND a data analyst!

Yes, we're going to use Git Bash + GitHub throughout the project, not just at the end.

I actually love this approach because your GitHub contribution history will show the development of the project over time. Recruiters will be able to see commits as you build the database, import data, clean it, write queries and develop your dashboard.

One thing I want you to understand: we're not going to manufacture activity just to make your contribution graph look busy. Every commit will represent actual work completed. That's a much stronger story to tell in an interview.

1. Our project workflow
Project setup

Create the GitHub repository, local folders and README.

Database design

Create the relational database structure and SQL table scripts.

Data importing

Import the Olist CSV files into Oracle.

Data cleaning

Identify missing values, duplicates and inconsistencies.

SQL analysis

Write queries from beginner to advanced SQL.

Power BI dashboard

Build visualisations and communicate business insights.

Final documentation

Publish the ERD, findings, dashboard screenshots and recommendations.

2. Let's set up your GitHub repository first
I suggest naming it:

olist-ecommerce-data-analysis

Flor Hoyos | Data Analyst Portfolio - SQL, Python, Tableau Projects
Your repository should eventually look something like this:

olist-ecommerce-data-analysis/
│
├── data/
│   └── raw/              # Original CSV files (not uploaded)
│
├── database/
│   ├── create_tables.sql
│   └── relationships.sql
│
├── sql/
│   ├── data_exploration.sql
│   ├── data_cleaning.sql
│   ├── sales_analysis.sql
│   └── customer_analysis.sql
│
├── powerbi/
│
├── documentation/
│
├── .gitignore
└── README.md
Important: We won't upload all the original CSV files to GitHub. We'll keep them locally and add them to .gitignore. This keeps the repository manageable and avoids unnecessarily redistributing the dataset. We'll document the Kaggle source in the README.

3. Your first Git Bash session
Open Git Bash and navigate to where you want your project folder.

For example, if you want it on your Desktop:

cd ~/Desktop

Create the project folder:

mkdir olist-ecommerce-data-analysis
cd olist-ecommerce-data-analysis

Initialise Git:

git init

Create your folders:

mkdir database sql powerbi documentation data
mkdir data/raw

Create your initial files:

touch README.md .gitignore

Open the project in VS Code:

code .

4. Configure your .gitignore
Inside .gitignore, add:

# Raw dataset
data/raw/

# Temporary files
*.log
*.tmp

# System files
.DS_Store
Thumbs.db

# IDE files
.vscode/
This prevents the raw CSV dataset from being accidentally committed.

5. Your first commit
Once you've created your folders and files, run:

git add .
git commit -m "Initial project setup and repository structure"

This is your first documented development milestone!

6. Create your GitHub repository
Go to GitHub – Create a new repository.

Use these settings:

Repository name: olist-ecommerce-data-analysis

Description: End-to-end e-commerce data analysis project using Oracle SQL and Power BI.

Visibility: Public

Do not initialise with a README (we've already created one locally).

After creating it, GitHub will show you commands to connect your local repository.

They'll look like this:

git branch -M main
git remote add origin YOUR_REPOSITORY_URL
git push -u origin main

Replace the URL with your actual repository URL.

Our commitment strategy
This is how I want us to document our progress:

Milestone

Example commit

Repository setup

Initial project setup

Database design

Create relational database schema

Table creation

Add customer and order tables

Data import

Import customer and order datasets

Data cleaning

Identify missing and duplicate records

SQL analysis

Analyse monthly revenue trends

Advanced SQL

Add customer segmentation queries

Dashboard

Develop sales performance dashboard

Each commit should contain real, tested work.

Before we proceed, one thing!
I want to establish exactly where you are so I don't give you instructions that skip steps.

Tell me your current setup:

Git Bash


Installed and ready

I need to install it
GitHub


I have an account

I need to create an account
Olist dataset


Extracted into a separate folder

Already inside my project folder
We're going to build this from the ground up. By the end, you won't just have a GitHub repository; you'll have a project you understand well enough to defend in a technical interview. That's the goal, bestie. ❤️

i stopped at number 3 because im going to do this thing using sql developer not vs code
Chomiiii, that's perfectly fine! 😂❤️ We can absolutely use Oracle SQL Developer for all our SQL development and Git Bash for version control.

Actually, this is a good setup for your project because you'll get practical experience with Oracle, PL/SQL and Git.

Let's adjust our workflow.

1. Our tools
Oracle SQL Developer Oracle Corporation Oracle Database PNG
Oracle SQL Developer

Creating tables, importing CSVs, writing SQL queries, analysing data and testing scripts.

Part 2: To Git or not to Git — Command Line (Git Bash) | by Joe | Medium
Git Bash

Tracking changes, committing work and pushing updates to GitHub.

Microsoft to acquire GitHub - AfterDawn
GitHub

Hosting your portfolio project and documenting your progress.

2. Our adjusted project structure
We'll still use the folder structure, but our SQL files will be created and saved from SQL Developer.

olist-ecommerce-data-analysis/
│
├── database/
│   ├── create_tables.sql
│   └── relationships.sql
│
├── sql/
│   ├── 01_data_exploration.sql
│   ├── 02_data_cleaning.sql
│   ├── 03_sales_analysis.sql
│   ├── 04_customer_analysis.sql
│   └── 05_advanced_analysis.sql
│
├── data/
│   └── raw/ 
│
├── powerbi/
├── documentation/
├── README.md
└── .gitignore
You can save SQL Developer worksheets into the relevant folders using File → Save.

3. Let's establish your Oracle environment
Before importing the Olist files, I need to know something important.

Are you already connected to an Oracle database through SQL Developer?

Your SQL Developer setup


Yes, I have an existing connection

I have SQL Developer but no database connection

I still need to install or configure Oracle
Which Oracle database are you using?


Oracle Database XE

Oracle 19c

Oracle 21c

Oracle Database 23ai

I'm not sure
One more thing: Don't import the CSV files just yet. First, we'll establish the database connection, design our tables and understand the relationships. I want us to build this like a real data analyst working on a business project, not rush through it. ❤️

my oracle is perfect i was testing it to see if its still fine, it is and i use oracle 11g
PERFECTTT! 😭❤️ We're officially ready to get our hands dirty.

Oracle 11g is absolutely fine for this project. We just need to account for its older SQL syntax and features when writing our queries. We'll avoid relying on newer Oracle features that aren't supported in 11g.

Stage 1: Prepare our project workspace
Before creating tables, let's make sure our local project folder is organised.

Your folder should look like this:

olist-ecommerce-data-analysis/
│
├── database/
├── sql/
├── data/
│   └── raw/
├── powerbi/
├── documentation/
├── README.md
└── .gitignore
Move your extracted Olist CSV files into data/raw/.

Don't modify the original files.

Stage 2: Understand the database we're building
The Olist dataset contains several CSV files. These are the main tables we'll work with:

CSV file

Database table

olist_customers_dataset

CUSTOMERS

olist_orders_dataset

ORDERS

olist_order_items_dataset

ORDER_ITEMS

olist_products_dataset

PRODUCTS

olist_sellers_dataset

SELLERS

olist_order_payments_dataset

ORDER_PAYMENTS

olist_order_reviews_dataset

ORDER_REVIEWS

olist_geolocation_dataset

GEOLOCATION

product_category_name_translation

CATEGORY_TRANSLATION

We'll examine the columns and establish primary and foreign keys before building the schema.

Stage 3: Your first SQL Developer task
Open Oracle SQL Developer.

Open a new SQL Worksheet and execute:

SELECT * FROM v$version;

Then:

SELECT USER FROM dual;

And finally:

SELECT SYSDATE FROM dual;

These are simple checks to confirm your Oracle version, connected username and database date.

Expected outcome: All three queries should execute successfully.

Stage 4: Our GitHub milestone
After completing the initial project folder setup, we'll commit it:

git add .
git commit -m "Set up Olist analytics project structure"
git push

We'll keep the GitHub history meaningful as the project develops.

Now, I want you to do one thing before we start creating tables.

Open your extracted Olist folder and tell me:

How many CSV files did you receive?

You can also send me a screenshot of the folder.

I want to inspect the actual files we're working with before designing the database. That way, our Oracle schema will match the dataset instead of us guessing column names and data types.

Let's build something worth putting on that CV, chomi. ❤️

before that lol, file iks created yes but lets make it shw on github too please?
LMAOOO 😭❤️ Yes chomi! Let's get our first project milestone onto GitHub BEFORE moving forward.

We want your local project folder and your GitHub repository connected so that every time we complete a task, we can push the changes online.

Step 1: Open Git Bash inside your project folder
Navigate to the folder you created:

cd ~/Desktop/olist-ecommerce-data-analysis

If you created it somewhere else, navigate to that location instead.

Check that you're in the correct folder:

pwd
ls -la

Step 2: Initialise Git
Run:

git init

Then:

git branch -M main

Step 3: Connect to GitHub
First, create a new Public repository on GitHub named:

olist-ecommerce-data-analysis

Do not tick the options to create a README, .gitignore or licence. We're creating those locally.

Copy your repository URL. It should look similar to:

https://github.com/YOUR-USERNAME/olist-ecommerce-data-analysis.git
In Git Bash, run:

git remote add origin YOUR-REPOSITORY-URL

Check the connection:

git remote -v

Step 4: Upload your project
Run these commands:

git add .
git commit -m "Initial project setup"
git push -u origin main

First GitHub milestone
Your repository should now display your project files!

Step 5: Check GitHub
Open your repository in your browser and refresh.

You should see your folders and files.

Let's do this together
I don't want you rushing through Git commands and getting an error that we could have avoided.

Start with Step 1 and Step 2.

Once you've run git init, tell me what Git Bash displays.

We'll connect the repository and push your first commit together. One step at a time, chomi. ❤️




description?
Use this for your GitHub repository description, chomi:

An end-to-end e-commerce data analytics project using Oracle SQL (11g) and Power BI to explore sales performance, customer behaviour, product trends, and business insights using the Brazilian Olist E-Commerce dataset.

Recommended repository details:

Name: olist-ecommerce-data-analysis

Description: Use the text above.

Visibility: Public

Add README: Leave unchecked for now.

Add .gitignore: None (we're creating our own).

License: None for now.

We're keeping it professional and recruiter-friendly. ❤️

error; ~/Downloads/olist-ecommerce-data-analysis (master)
$ git add .
git commit -m "Initial project setup"
git push -u origin main
[master (root-commit) 6fdaa64] Initial project setup
 2 files changed, 0 insertions(+), 0 deletions(-)
 create mode 100644 .gitignore
 create mode 100644 README.md
error: src refspec main does not match any
error: failed to push some refs to 'https://github.com/TinyikoMakhubele/SQL-Olist-Ecommerce-Data-Ana
lysis.git'

USER@DESKTOP-5MN4E29 MINGW64 ~/Downloads/olist-ecommerce-data-analysis (master)
$
CHOMI, don't panic! 😂❤️ Your commit was successful. Nothing is lost.

I can see exactly what happened.

Your Git Bash currently says:

(master)

But you're trying to push:

main

Your local branch is called master, while GitHub expects main. That's why Git cannot find the main branch.

Let's fix it (one command)
In Git Bash, run:

git branch -M main

This renames your current branch from master to main.

Now push again:

git push -u origin main

What should happen?
Git should upload your two files:

.gitignore

README.md

And your local main branch will be connected to GitHub's main branch.

Your first commit is already saved locally
Verify your work
Run:

git status

Ideally, you'll see:

On branch main
Your branch is up to date with 'origin/main'.

nothing to commit, working tree clean
Do those two commands and tell me what Git Bash displays.

We're officially starting your GitHub contribution history! ❤️

it says up to date but the files we reated likke data, database, documentation are not there
AHHH okay chomi 😂❤️ I see what's happening. Don't worry, this is a very common Git beginner issue.

Your GitHub push worked, but Git is only tracking the two files you committed:

.gitignore

README.md

Why aren't the folders showing?

Git does not track empty folders. Even if you created data, database, documentation, sql and powerbi, Git won't upload them until they contain files.

Step 1: Let's check your folders
In Git Bash, run:

ls -la

You should see your folders listed.

Step 2: Give each folder a placeholder file
Run these commands:

touch database/.gitkeep
touch sql/.gitkeep
touch data/.gitkeep
touch documentation/.gitkeep
touch powerbi/.gitkeep

These .gitkeep files are placeholders that allow Git to track otherwise empty folders.

Step 3: Commit the changes
Now run:

git add .
git commit -m "Add project directory structure"

Step 4: Push to GitHub
git push

Step 5: Check your GitHub repository
Refresh your repository page.

You should now see:

 database/

 sql/

 data/

 documentation/

 powerbi/

 README.md

 .gitignore

One little thing: We're not uploading the raw Olist CSV files yet. We'll keep those locally and use SQL Developer to work with them.

Run those commands and let's get your repository looking right. ❤️

donee
BESTIEEEEE 😭❤️ LOOK AT YOU! Your first project structure is officially on GitHub!

And the best part? You've already made two meaningful commits:

Initial project setup

Add project directory structure

That's exactly how we want to build this portfolio: documenting the process as we go.

Next milestone: Database exploration
Now we're moving into the actual data analysis work.

Before we create tables in Oracle 11g, we'll:

Inspect all the Olist CSV files.

Understand what information each file contains.

Identify primary keys and foreign keys.

Design our Entity Relationship Diagram (ERD).

Create the database tables using SQL.

Your next task: Open your extracted Olist dataset folder and send me a screenshot showing all the CSV filenames.

We'll use the actual dataset structure to design our database. No guessing column names!

We're building a project that deserves a place on that CV, Tinyiko. ❤️




Ads do not influence the answers you get from ChatGPT. Your chats stay private. 
Learn about ads and personalization
i checked the files an the content oln the files lol we have a lot to do, orders are like close to 100K lol yho. we have 1.olist_customers_dataset,2.olist_geolocation_dataset,3.olist_order_items_dataset,4.olist_order_payments_dataset,5.olist_order_reviews_dataset,6.olist_orders_dataset,7.olist_product_dataset.8.olist_sellers_dataset,9.product_category_name_translation
CHOMIIII 😭😭 Welcome to the real world of data analytics! Almost 100K orders?! Yho, we've got work to do!

But listen, this is exactly why I wanted us to use Olist. We're not analysing a tiny classroom dataset with 50 rows. We're working with a realistic e-commerce transactional dataset.

And you've identified all nine files. Excellent!

One important thing: Don't let the size intimidate you. We are not going to analyse 100K records manually. That's what SQL is for. 😂

1. Our nine datasets
Let's organise what we've got:

No.

Dataset

What it contains

1

Customers

Customer details and location

2

Geolocation

Geographic coordinates and postal codes

3

Order items

Products purchased per order

4

Order payments

Payment methods and amounts

5

Order reviews

Customer ratings and feedback

6

Orders

Order dates and delivery status

7

Products

Product information

8

Sellers

Seller details and location

9

Category translation

Portuguese-to-English product categories

Small correction for our documentation: the seventh file is normally named olist_products_dataset.csv.

2. Understanding the relationships
This is where things get interesting. These files aren't independent. They connect to one another through identifiers.

Here's a simplified view of our database:

E-commerce dataset by Olist (SQLite) | Kaggle
For example:

One customer can place multiple orders.

One order can contain multiple products.

One order can have multiple payment records.

One order can receive a customer review.

One seller can sell multiple products through different order items.

This is what will allow us to demonstrate JOINs and relational database knowledge.

3. Don't worry about the volume
Some of these files are actually larger than others.

For the standard Olist dataset, approximate record counts are:

Dataset

Approximate records

Customers

99,441

Geolocation

1,000,163

Order items

112,650

Payments

103,886

Reviews

99,224

Orders

99,441

Products

32,951

Sellers

3,095

Category translation

71

Notice something interesting? Geolocation has approximately one million records!

Oracle 11g can handle this dataset. We just need to design the tables properly and import the data carefully.

4. Our next task: Data profiling
Before creating database tables, we need to understand the actual structure of every CSV.

For each file, we'll investigate:

Column names.

Data types.

Number of records.

Missing values.

Duplicate records.

Potential primary keys.

Potential foreign keys.

This is called data profiling, and it's an important part of professional data analysis.

5. Our next GitHub milestone
Once we complete the initial dataset inspection, we'll create a documentation file:

documentation/dataset_overview.md

It will explain all nine datasets, their purposes, record counts and relationships.

Then we'll commit it:

git add .
git commit -m "Document Olist dataset structure and overview"
git push

That gives recruiters evidence of your analytical process, not just your final dashboard.

One thing before we proceed ❤️
Have you already moved the nine CSV files into your project's data/raw/ folder, or are they still in the separate extracted Downloads folder?

I want to organise the project correctly before we start importing anything into Oracle.

yes yes they are
YAYYYY! 😭❤️ Now we're officially ready for the technical part.

Our project structure is in place, the dataset is organised, GitHub is connected, and Oracle 11g is working.

Let's move into Phase 1: Data Understanding & Profiling.

Step 1: Document our dataset
Inside your project folder, create a new file:

documentation/dataset_overview.md

You can do this directly in File Explorer:

Open documentation.

Create a new text file.

Rename it to dataset_overview.md.

Open it using Notepad.

Paste this initial documentation:

Olist E-Commerce Data Analytics Project
1. Project Overview
This project analyses the Brazilian Olist E-Commerce dataset to investigate sales performance, customer purchasing behaviour, product performance, payment patterns and delivery efficiency.

The project uses Oracle SQL (11g) for database management and data analysis, with Power BI planned for data visualisation.

2. Dataset Overview
The dataset consists of nine CSV files:

Dataset	Description
Customers	Customer information and location
Geolocation	Brazilian postal codes and geographic coordinates
Order Items	Products included in customer orders
Order Payments	Payment methods and transaction amounts
Order Reviews	Customer ratings and feedback
Orders	Order status and purchase/delivery timestamps
Products	Product details and category information
Sellers	Seller information and location
Category Translation	Portuguese-to-English product category translations
3. Project Objectives
Analyse overall e-commerce sales performance.

Identify customer purchasing patterns.

Evaluate product and category performance.

Investigate payment preferences.

Analyse delivery performance.

Examine customer satisfaction and reviews.

Develop business recommendations using data-driven insights.

4. Tools and Technologies
Oracle SQL Developer

Oracle Database 11g

SQL and PL/SQL

Git and GitHub

Microsoft Power BI

5. Project Status
Current stage: Dataset exploration and data profiling.

Further analysis, database development and visualisation will be documented as the project progresses.

Step 2: Upload this milestone to GitHub
Once you've saved the file, open Git Bash inside your project folder and execute:

git add documentation/dataset_overview.md
git commit -m "Add initial dataset documentation"
git push

Step 3: Our next technical exercise
We're going to inspect the actual CSV columns and identify the data types before designing our Oracle tables.

I want to start with the olist_orders_dataset.csv because it's central to the entire project.

We'll investigate:

Order ID

Customer ID

Order status

Purchase timestamp

Approval timestamp

Carrier handover timestamp

Delivery timestamp

Estimated delivery date

Save the documentation and push it first. Then tell me when it's on GitHub.

We're taking this seriously, chomi. Every stage should leave behind evidence of your work. ❤️

can i do this on a word document?
Of course you can, chomi! ❤️ But there's a small distinction I want you to understand.

For a professional GitHub portfolio, I'd recommend keeping both Word and Markdown documentation, because they serve slightly different purposes.

Word (.docx)

Markdown (.md)

Good for detailed reports

Good for GitHub documentation

Professional formatting

Displays directly on GitHub

Useful for formal submissions

Easy to update through Git

Can include diagrams and tables

Supports headings, tables and images

My recommendation
Let's use:

README.md — Your project's introduction, visible immediately on GitHub.

dataset_overview.md — Technical documentation of the nine datasets.

Dataset_Overview.docx — A more polished report you can include in your portfolio.

You can create the Word document in Microsoft Word and save it inside your documentation folder.

Your documentation folder

dataset_overview.md

GitHub
Dataset_Overview.docx

Portfolio report
And yes, you can upload the Word document to GitHub too.

One thing: I don't want you spending hours formatting documents when we still have SQL tables to build. Let's keep the report neat, professional and focused.

We're building an actual data analytics portfolio, not just collecting pretty documents. 😂❤️

okay we can use note pad then
Perfecttt! 😂❤️ Notepad it is. We'll use Markdown (.md), which is ideal for GitHub documentation.

Let's do this:

Open your documentation folder.

Right-click → New → Text Document.

Rename it to dataset_overview.md.

Important: Make sure it doesn't become dataset_overview.md.txt. If necessary, enable View → File name extensions in File Explorer.

Open it with Notepad.

Paste the documentation I gave you earlier.

Save with Ctrl + S.

Then open Git Bash in your project folder:

git add .
git commit -m "Add initial dataset documentation"
git push

Refresh GitHub and check that the file appears under documentation.

Our next milestone: We'll start inspecting the Olist orders dataset and prepare our first Oracle SQL table.

One step at a time, chomi. We're building your portfolio properly! ❤️

okay done, im curious why we named our text file with .md at the end because i just p;ushed everthing on github and lol its wriiten dataset overview.md.txt lol
LMAOOOO 😭😂 Chomi, Windows has played us!

Okay, let me explain because this is actually something useful to understand as an IT graduate.

Why did we use .md?
.md stands for Markdown.

Markdown is a lightweight markup language used to format documentation. It's particularly popular among developers and data analysts because GitHub can display it beautifully.

For example:

README.md displays as a formatted introduction on your GitHub homepage.

dataset_overview.md displays as a properly formatted document with headings, tables and lists.

.txt is simply a plain text file without Markdown formatting recognition.

Why did yours become .md.txt?
Windows Notepad automatically adds .txt to new text documents.

So even though you typed:

dataset_overview.md

Windows saved it as:

dataset_overview.md.txt

GitHub sees it as a normal text file, not a Markdown document.

Let's fix it
How To Show File Extension On Windows File Explorer
Step 1. Show file extensions

Open File Explorer → View → tick File name extensions.

Change File Extension in Windows 11 Directly
Step 2. Rename your file

Change:

dataset_overview.md.txt

To:

dataset_overview.md

Accept the extension warning.

Step 3. Push the correction to GitHub
In Git Bash, run:

git add -A
git commit -m "Correct dataset documentation file extension"
git push

Refresh GitHub. It should now recognise your file as Markdown.

Little IT lesson for today: File extensions matter because they tell the operating system and applications how to interpret a file.

And look at that, we're already learning things beyond SQL! 😂❤️

well lol its  now correct however its not so beautiful on github because i made solme changes lol
LMAOOO 😭❤️ Chomi, welcome to the developer experience: you change one thing, push it to GitHub, open it and suddenly it doesn't look the way you imagined!

But that's okay. Markdown takes a little getting used to.

Here's what I want us to do: let's make your documentation look like a professional technical project report.

For example, Markdown supports:

# Main headings

## Subheadings

**bold text**

Tables

Bullet points

Numbered steps

Code blocks

My suggestion
Send me either:

A screenshot of how your documentation currently looks on GitHub, or

Paste the contents of your dataset_overview.md file here.

I'll help you improve the formatting while preserving your own writing and project information.

And don't worry about making mistakes. We're documenting a real project, and learning how to present technical work is part of becoming a good analyst. ❤️

here:Olist E-Commerce Data Analytics Project 

1. Project Overview

This project analyses the Brazilian Olist E-Commerce dataset to investigate sales performance, customer purchasing behaviour, product performance, payment patterns and delivery efficiency.

The project uses Oracle SQL  for database management and data analysis, with Power BI planned for data visualisation.

2. Dataset Overview

The dataset consists of nine CSV files:

1.Customers-Customer information and location 
2.Geolocation-Brazilian postal codes and geographic coordinates
3.Order Items-Products included in customer orders 
4.Order Payments-Payment methods and transaction amounts 
5.Order Reviews -Customer ratings and feedback 
6.Orders-Order status and purchase/delivery timestamps 
7.Products-Product details and category information
8.Sellers-Seller information and location
9.Category Translation-Portuguese-to-English product category translations

3. Project Objectives

-Analyse overall e-commerce sales performance.
-Identify customer purchasing patterns.
-Evaluate product and category performance.
-Investigate payment preferences.
-Analyse delivery performance.
-Examine customer satisfaction and reviews.
-Develop business recommendations using data-driven insights.

4. Tools and Technologies

- Oracle SQL Developer
- Oracle Database 
- SQL and PL/SQL
- Git and GitHub
- Microsoft Power BI

5. Project Status

Current stage: Dataset exploration and data profiling.

Further analysis, database development and visualisation will be documented as the project progresses.
CHOMI 😭❤️ Your content is actually good! The problem isn't what you've written; it's how Markdown interprets the formatting.

For example, 1.Customers isn't automatically recognised as a numbered list, and -Analyse needs a space after the hyphen.

Let's polish it without changing your meaning. I also want your GitHub documentation to look intentional and professional.

Replace your current dataset_overview.md with this:
Olist E-Commerce Data Analytics Project
1. Project Overview
This project analyses the Brazilian Olist E-Commerce dataset to investigate sales performance, customer purchasing behaviour, product performance, payment patterns, and delivery efficiency.

The project uses Oracle SQL for database management and data analysis, with Microsoft Power BI planned for data visualisation.

2. Dataset Overview
The dataset consists of nine CSV files:

No.	Dataset	Description
1	Customers	Customer information and location
2	Geolocation	Brazilian postal codes and geographic coordinates
3	Order Items	Products included in customer orders
4	Order Payments	Payment methods and transaction amounts
5	Order Reviews	Customer ratings and feedback
6	Orders	Order status and purchase/delivery timestamps
7	Products	Product details and category information
8	Sellers	Seller information and location
9	Category Translation	Portuguese-to-English product category translations
3. Project Objectives
The main objectives of this project are to:

Analyse overall e-commerce sales performance.

Identify customer purchasing patterns.

Evaluate product and category performance.

Investigate payment preferences.

Analyse delivery performance.

Examine customer satisfaction and reviews.

Develop business recommendations using data-driven insights.

4. Tools and Technologies
The following tools and technologies will be used throughout the project:

Oracle SQL Developer – SQL development and database management.

Oracle Database 11g – Relational database management.

SQL and PL/SQL – Data querying, manipulation and analysis.

Git and GitHub – Version control and project documentation.

Microsoft Power BI – Data visualisation and dashboard development.

5. Project Status
Current Stage: Dataset Exploration and Data Profiling.

Further analysis, database development, SQL queries and visualisations will be documented as the project progresses.

This project is a practical demonstration of SQL, relational database management, data analysis and business intelligence skills.

What makes this version better?
Proper headings that GitHub recognises.

A clean dataset table instead of crowded numbered text.

Consistent spacing and bullet points.

Bold formatting for important technologies.

A clear project status section.

Now let's update GitHub
Save the changes in Notepad using Ctrl + S.

Then in Git Bash:

git add documentation/dataset_overview.md
git commit -m "Improve dataset overview documentation"
git push

Refresh your GitHub repository.

One more thing, chomi: Don't underestimate documentation. Recruiters should be able to open your repository and understand what you're building without having to decode everything themselves.

We're building both the technical skills and the professional presentation. ❤️

perfecttt
YASSSS CHOMIIII! 😭❤️

Our GitHub is slowly starting to look like a real data analyst's portfolio!

And I love that you're making changes, committing them and learning Git along the way. That's exactly the habit we want to develop.

Next up: Phase 1 — Data Profiling using Oracle SQL Developer.

We're going to start with the olist_orders_dataset.csv, understand its columns, investigate its records and prepare our first database table.

No rushing. No blindly copying queries. I want you to understand every step so you can confidently explain this project to a recruiter.

We're cookingggg! 🥹💻

my findings:

order_id-general	customer_id-general	order_status-general	order_purchase_timestamp-custom	order_approved_at-custom	order_delivered_carrier_date-custom	order_delivered_customer_date-custom	order_estimated_delivery_date-custom
CHOMIIII! ❤️ You're getting into the actual data profiling now!

These are the eight columns in our olist_orders_dataset.csv. Excellent start.

I can see that you've identified the column names and their apparent data types. Let's organise your findings into proper technical documentation.

1. Orders dataset: column analysis
Column

Proposed Oracle 11g datatype

Purpose

order_id

VARCHAR2(50)

Unique order identifier

customer_id

VARCHAR2(50)

Identifies the customer

order_status

VARCHAR2(30)

Current order status

order_purchase_timestamp

TIMESTAMP

Date and time of purchase

order_approved_at

TIMESTAMP

Order approval date and time

order_delivered_carrier_date

TIMESTAMP

Date handed to carrier

order_delivered_customer_date

TIMESTAMP

Date delivered to customer

order_estimated_delivery_date

TIMESTAMP

Estimated delivery date

These are proposed data types. We'll verify the actual CSV values and timestamp formats before creating the table.

2. What we can already identify
Potential primary key:

- order_id

Potential foreign key:

- customer_id references the CUSTOMERS table.

Important analytical opportunities:

Calculate the time between purchase and approval.

Measure delivery turnaround time.

Identify late deliveries.

Compare estimated and actual delivery dates.

Analyse order statuses.

Already, we're seeing opportunities for meaningful business insights!

3. Let's investigate the actual data
Before creating the table, I want you to inspect three things in the CSV:

Does every order_id have a unique value?

Are there blank cells in the timestamp columns?

What timestamp format is being used? For example: 2017-10-02 10:56:33.

Missing timestamps aren't necessarily errors. For example, an order that hasn't been delivered yet may legitimately have an empty delivery date.

4. Document your findings
Let's create:

documentation/orders_dataset_profile.md

Record the eight columns, their proposed data types and the observations above. We'll update the document as we investigate.

Then commit it:

git add .
git commit -m "Document initial orders dataset profile"
git push

One question before we proceed: When you say general and custom, are those classifications from the tool you used to inspect the CSV, or are you describing the data types yourself?

I want to make sure we're distinguishing actual source data types from our proposed Oracle data types. ❤️

yes i checked the format on each and every colum and the format is that way on the csv file? unless i missed something am i supposed to do this on sql?
Ahhhhh, okay chomi! 😂❤️ Now I understand what you did.

You opened the CSV file and inspected each column's format. That's perfectly fine! You haven't done anything wrong.

But there's an important distinction between inspecting data in a CSV file and profiling data using SQL.

1. What you've done so far
You've completed an initial visual inspection of the orders dataset.

That's useful because we've identified:

Eight columns.

General fields such as IDs and order status.

Custom date/time fields.

However, we haven't yet established whether the IDs are unique, whether there are missing values or whether the data contains inconsistencies.

2. What we're going to do in SQL Developer
Yes! I want us to perform the actual data profiling using SQL.

Our workflow will be:

CSV inspection

You've completed this.

Done
Import data into Oracle 11g

Load the original orders CSV into a staging table.

SQL data profiling

Investigate record counts, duplicates, NULL values and date formats.

Data cleaning

Identify and handle genuine data quality issues.

Database design

Create our final relational tables and relationships.

3. Let's start with an important SQL concept
Once we import the orders data, one of our first queries will be:

SELECT COUNT(*)
FROM orders_staging;

This tells us how many records are in the table.

Then:

SELECT order_status, COUNT(*)
FROM orders_staging
GROUP BY order_status;

This tells us how many orders fall under each status.

And:

SELECT COUNT(*)
FROM orders_staging
WHERE order_delivered_customer_date IS NULL;

This helps us investigate missing delivery dates.

See the difference? We're moving from simply looking at data to asking questions and using SQL to find answers.

4. Your next step
Before we import anything, I want to know whether you're comfortable importing CSV files into Oracle SQL Developer.

Have you ever used the Import Data wizard in SQL Developer?

If not, I'll walk you through it from the beginning. We'll start with the orders dataset and take it one table at a time.

And chomi, please don't feel like you should already know all of this. You're here to learn, and we're going to make sure you understand the process, not just copy SQL commands. ❤️

no please help me import remember im still a beginner
Of course, chomi! 🥹❤️ And we're going to take this slowly. I'll explain every click, what it does and why we're doing it. No assuming you already know things.

We're going to import only the Orders CSV first. Once we get that right, the other eight files will be much easier.

Phase 1: Importing the Orders dataset into Oracle 11g
Step 1. Open your SQL Developer
Open Oracle SQL Developer.

Find your existing database connection on the left under Connections.

Click the small arrow next to your connection to expand it.

Make sure you're connected (the connection should show as active).

Lab 1.2: PL/SQL Development Environment | PL/SQL Concepts | InformIT
Step 2. Find the Orders CSV file
Navigate to your project folder:

olist-ecommerce-data-analysis/data/raw/

Find:

olist_orders_dataset.csv

Remember where it is saved because we'll need it in the next step.

Step 3. Create a staging table
Before importing, we're going to create something called a staging table.

A staging table is a temporary holding area where we bring raw data into the database before cleaning and analysing it.

For now, we'll create all eight columns as VARCHAR2.

Why? Because we want to preserve the original CSV values during import, especially the dates. We'll convert and validate them later.

Open a new SQL Worksheet by right-clicking your connection and selecting SQL Worksheet.

Paste this:

CREATE TABLE orders_staging (
    order_id VARCHAR2(50),
    customer_id VARCHAR2(50),
    order_status VARCHAR2(30),
    order_purchase_timestamp VARCHAR2(30),
    order_approved_at VARCHAR2(30),
    order_delivered_carrier_date VARCHAR2(30),
    order_delivered_customer_date VARCHAR2(30),
    order_estimated_delivery_date VARCHAR2(30)
);

Press Ctrl + Enter to execute.

Expected result
Table ORDERS_STAGING created.

Step 4. Import the CSV
Now comes the actual importing!

Go back to the Connections panel.

Expand your connection.

Find Tables.

Right-click Tables.

Select Import Data.

Efficient Import and Export of Excel or CSV Files in SQL Developer
Browse and select olist_orders_dataset.csv.

Click Next.

In the import wizard, check that the file is recognised as comma-separated and that the first row contains column headers.

Continue until you reach the column mapping or target table screen.

Important: Select the existing ORDERS_STAGING table as the destination. Make sure the eight CSV columns map to the eight staging columns in the correct order.

Don't create another table automatically because we've already created ours.

Finish the import.

Step 5. Verify that the data arrived
Return to your SQL Worksheet and execute:

SELECT COUNT(*)
FROM orders_staging;

This counts all imported records.

Then:

SELECT *
FROM orders_staging
WHERE ROWNUM <= 10;

SELECT
    COUNT(*) AS total_orders,
    COUNT(order_approved_at) AS approved_dates,
    COUNT(order_delivered_carrier_date) AS carrier_dates,
    COUNT(order_delivered_customer_date) AS customer_delivery_dates,
    COUNT(order_estimated_delivery_date) AS estimated_delivery_dates
FROM orders_staging;


SELECT
    order_status,
    COUNT(*) AS total_orders,
    COUNT(order_delivered_customer_date) AS delivered_orders,
    COUNT(*) - COUNT(order_delivered_customer_date) AS missing_delivery_dates
FROM orders_staging
GROUP BY order_status
ORDER BY total_orders DESC;


SELECT
    order_id,
    customer_id,
    order_status,
    order_purchase_timestamp,
    order_delivered_carrier_date,
    order_delivered_customer_date
FROM orders_staging
WHERE
    (order_status = 'delivered'
     AND order_delivered_customer_date IS NULL)
    OR
    (order_status = 'canceled'
     AND order_delivered_customer_date IS NOT NULL);
     
     
     
     SELECT
    CASE
        WHEN order_delivered_customer_date >
             order_estimated_delivery_date
        THEN 'Late'

        WHEN order_delivered_customer_date <
             order_estimated_delivery_date
        THEN 'Early'

        ELSE 'On Time'
    END AS delivery_performance,

    COUNT(*) AS total_orders

FROM orders_staging

WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL

GROUP BY
    CASE
        WHEN order_delivered_customer_date >
             order_estimated_delivery_date
        THEN 'Late'

        WHEN order_delivered_customer_date <
             order_estimated_delivery_date
        THEN 'Early'

        ELSE 'On Time'
    END

ORDER BY total_orders DESC;


SELECT
    ROUND(
        AVG(
            TO_DATE(order_delivered_customer_date, 'YYYY-MM-DD HH24:MI:SS')
            -
            TO_DATE(order_estimated_delivery_date, 'YYYY-MM-DD HH24:MI:SS')
        ), 2
    ) AS avg_days_late
FROM orders_staging
WHERE order_status = 'delivered'
  AND TO_DATE(order_delivered_customer_date, 'YYYY-MM-DD HH24:MI:SS')
      >
      TO_DATE(order_estimated_delivery_date, 'YYYY-MM-DD HH24:MI:SS');
      

SELECT
    TO_CHAR(
        TO_DATE(order_purchase_timestamp, 'YYYY-MM-DD HH24:MI:SS'),
        'YYYY-MM'
    ) AS purchase_month,

    COUNT(*) AS late_orders,

    ROUND(
        AVG(
            TO_DATE(order_delivered_customer_date, 'YYYY-MM-DD HH24:MI:SS')
            -
            TO_DATE(order_estimated_delivery_date, 'YYYY-MM-DD HH24:MI:SS')
        ), 2
    ) AS avg_days_late

FROM orders_staging

WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL
  AND TO_DATE(order_delivered_customer_date, 'YYYY-MM-DD HH24:MI:SS')
      >
      TO_DATE(order_estimated_delivery_date, 'YYYY-MM-DD HH24:MI:SS')

GROUP BY TO_CHAR(
    TO_DATE(order_purchase_timestamp, 'YYYY-MM-DD HH24:MI:SS'),
    'YYYY-MM'
)

ORDER BY purchase_month;


SELECT
    TO_CHAR(
        TO_DATE(order_purchase_timestamp, 'YYYY-MM-DD HH24:MI:SS'),
        'YYYY-MM'
    ) AS purchase_month,

    COUNT(*) AS total_delivered_orders,

    SUM(
        CASE
            WHEN TO_DATE(order_delivered_customer_date, 'YYYY-MM-DD HH24:MI:SS')
                 >
                 TO_DATE(order_estimated_delivery_date, 'YYYY-MM-DD HH24:MI:SS')
            THEN 1
            ELSE 0
        END
    ) AS late_orders,

    ROUND(
        SUM(
            CASE
                WHEN TO_DATE(order_delivered_customer_date, 'YYYY-MM-DD HH24:MI:SS')
                     >
                     TO_DATE(order_estimated_delivery_date, 'YYYY-MM-DD HH24:MI:SS')
                THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*), 2
    ) AS late_delivery_percentage

FROM orders_staging

WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL

GROUP BY TO_CHAR(
    TO_DATE(order_purchase_timestamp, 'YYYY-MM-DD HH24:MI:SS'),
    'YYYY-MM'
)

ORDER BY purchase_month;