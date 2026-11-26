# SHUSH Database Setup in SSMS

## 1. Run `SHUSH.sql`

1.  Open **SQL Server Management Studio (SSMS)**.

2.  Connect to your SQL Server instance.

3.  Click **New Query**.

4.  Open `database/SHUSH.sql` in a text editor.

5.  Copy all the SQL code from `SHUSH.sql`.

6.  Paste the code into the SSMS **New Query** window.

7.  Before executing, find this line in the pasted script:

    ``` sql
    CREATE USER [shush_app] FOR LOGIN [shush_app] WITH DEFAULT_SCHEMA=[dbo]
    ```

    Comment out that line by adding `--` at the beginning:

    ``` sql
    -- CREATE USER [shush_app] FOR LOGIN [shush_app] WITH DEFAULT_SCHEMA=[dbo]
    ```

    This is needed because the `shush_app` SQL Server login is created
    by the second script.

8.  Click **Execute** or press **F5**.

9.  Check the **Messages** tab and confirm that the script completed
    successfully.

## 2. Run `create_app_login.sql`

1.  In SSMS, click **New Query** again.

2.  Open `database/create_app_login.sql` in a text editor.

3.  Copy all the SQL code from `create_app_login.sql`.

4.  Paste the code into the new SSMS query window.

5.  Find the password in the `CREATE LOGIN` statement:

    ``` sql
    PASSWORD = N'ChangeThis!Str0ngPassw0rd'
    ```

6.  Replace the example password with your own strong password.

7.  Click **Execute** or press **F5**.

8.  Check the **Messages** tab and confirm that the script completed
    successfully.

## 3. Confirm the database and login

Open **New Query** and run:

``` sql
SELECT name
FROM sys.databases
WHERE name = N'SHUSH';
GO

SELECT name, type_desc
FROM sys.server_principals
WHERE name = N'shush_app';
GO

USE SHUSH;
GO

SELECT name, type_desc
FROM sys.database_principals
WHERE name = N'shush_app';
GO
```

The results should show the `SHUSH` database, the `shush_app` SQL Server
login, and the `shush_app` database user.
