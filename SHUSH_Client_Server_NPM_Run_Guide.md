# SHUSH Client and Server Setup (npm)

This guide explains how to install the required tools and run the SHUSH
frontend (client) and backend (server) from the project folder using the
VS Code terminal.

## 1. Install the required software

### Install Node.js and npm

1.  Open the official Node.js website: https://nodejs.org/
2.  Download and install the **LTS** version of Node.js.
3.  Keep the default installation options.
4.  Finish the installation.

npm is included with Node.js. You do not need to install npm separately.

### Check that Node.js and npm are installed

Open **VS Code** and select **Terminal → New Terminal**.

Run:

``` bash
node -v
npm -v
```

Both commands should display version numbers. If the commands are not
recognized, close and reopen VS Code (or restart the computer), then try
again.

## 2. Open the SHUSH project folder

In VS Code, open the main project folder:

``` text
SHUSH/
├── client/
├── database/
├── server/
├── package.json
└── package-lock.json
```

Open the terminal using **Terminal → New Terminal**.

Make sure the terminal is currently in the main `SHUSH` folder. You can
check with:

``` bash
pwd
```

On Windows Command Prompt, you can also use:

``` cmd
cd
```

If needed, change to your project folder. Example:

``` cmd
cd C:\Users\zidji\SHUSH
```

Use the actual location of your project if it is different.

## 3. Install the root project dependencies

In the terminal at the main `SHUSH` folder, run:

``` bash
npm install
```

Wait until npm finishes installing the packages.

This command reads the root `package.json` and installs the dependencies
listed there.

## 4. Install the client dependencies

Open a terminal and move into the `client` folder:

``` bash
cd client
```

Install the client packages:

``` bash
npm install
```

The client contains `vite.config.js`, so its development server is
normally started with the Vite script defined in `client/package.json`.

## 5. Run the client (frontend)

While the terminal is inside the `client` folder, run:

``` bash
npm run dev
```

Wait for Vite to show a local address in the terminal. It commonly looks
like:

``` text
http://localhost:5173/
```

Open the exact URL printed by your terminal in your browser.

Keep this terminal open while using the website.

## 6. Run the server (backend)

Open a **second terminal** in VS Code. Keep the client terminal running.

First, go to the main `SHUSH` folder:

``` bash
cd C:\Users\zidji\SHUSH
```

Check the scripts available in the root project:

``` bash
npm run
```

This displays the commands defined in the root `package.json`.

-   If the list contains a server command such as `server`, run the
    exact command shown, for example:

    ``` bash
    npm run server
    ```

-   If the root `package.json` defines a general start command for the
    backend, use the command shown in its `scripts` section.

The server source file shown in the project structure is:

``` text
server/src/server.js
```

If the root project dependencies have been installed and there is no
server start script, you can try starting that entry file directly from
the main `SHUSH` folder:

``` bash
node server/src/server.js
```

If this command reports a missing package, install the backend
dependencies in the folder containing the backend's `package.json` using
`npm install`. If there is no `server/package.json`, use the root
package dependencies and check the root `package.json` for the intended
backend start script.

Keep the server terminal open. The backend should display its startup
message or listening port. Use the port shown by the server.

## 7. Keep both running

You should have two terminals open:

**Terminal 1 -- Client**

``` bash
cd client
npm run dev
```

**Terminal 2 -- Server**

``` bash
cd C:\Users\zidji\SHUSH
npm run server
```

The second command is an example only: use it only if `server` is listed
in the root `package.json` scripts. Otherwise, use the backend start
command defined in that file or the direct entry-file command described
in Section 6.

Do not close either terminal while testing the SHUSH system.

## 8. Stop the application

To stop either the client or server, click inside its terminal and
press:

``` text
Ctrl + C
```

If npm asks whether to terminate the batch job, type `Y` and press
Enter.

## 9. Common npm errors

### `node` or `npm` is not recognized

-   Install Node.js LTS from https://nodejs.org/
-   Close and reopen VS Code.
-   Run `node -v` and `npm -v` again.

### `Missing script: "dev"`

-   Make sure the terminal is inside the `client` folder.
-   Open `client/package.json`.
-   Check the `scripts` section and run the script name listed there.

### `Missing script: "server"`

-   Open the root `package.json`.
-   Check its `scripts` section.
-   Run the actual backend script name listed there. Do not assume a
    script exists if it is not listed.

### `Cannot find module` or package not found

-   Check that you are in the correct project folder.
-   Run `npm install` in the folder containing the relevant
    `package.json`.
-   Try the start command again.

### Port already in use

Another application may already be using the port. Stop the other
running process or follow the port message shown in the terminal.

### Client opens but cannot connect to the backend

-   Confirm that the backend terminal is still running.
-   Check the backend's listening port.
-   Check the client API/base URL configuration and make sure it points
    to the correct backend address and port.
-   Check the backend terminal for database connection errors.

------------------------------------------------------------------------

**Reminder:** Start both the backend and frontend. The client is the
website interface; the server handles API requests and database
communication.
