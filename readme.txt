To run this healthcare application, you need to manage two main parts: the **Backend (Server & Database)** and the **Frontend (User Interface)**.

Since you are on Windows, the easiest way is to use the provided `setup.bat` file, but if you want to understand how it works or if the script fails, follow the manual steps below.

### 1. Start the Database (MongoDB)

The backend cannot start without MongoDB.

* **Open the Services App:** Press the `Windows Key`, type **Services**, and press Enter.
* **Find MongoDB:** Scroll down to **MongoDB Server (MongoDB)**.
* **Start it:** Right-click it and select **Start**.
* *Note: If you don't see it, you need to install [MongoDB Community Server](https://www.mongodb.com/try/download/community).*



---

### 2. Run the Backend

The backend handles the data (doctors, appointments, etc.).

1. Open a terminal (PowerShell or CMD).
2. Navigate to the project's backend folder:
```powershell
cd C:\Users\65eom\OneDrive\Documents\Webdevlopment\health-care-fullstack\backend

```


3. **Install dependencies** (only needed once):
```powershell
npm install

```


4. **Start the server:**
```powershell
npm start

```


*You should see "Server is running on port 5000" and "Connected to MongoDB".*

---

### 3. Run the Frontend

The frontend is what the user sees.

1. Open a **new, second terminal window** (do not close the backend one!).
2. Navigate to the frontend folder:
```powershell
cd C:\Users\65eom\OneDrive\Documents\Webdevlopment\health-care-fullstack\frontend

```


3. **Serve the files:**
```powershell
npx serve

```


4. **Open the link:** It will give you a URL like `http://localhost:3000` (or another port). Copy and paste that into your browser.

---

### Summary of Running State

| Component | Command | Default URL |
| --- | --- | --- |
| **Database** | Windows Services | `localhost:27017` |
| **Backend** | `npm start` | `http://localhost:5000` |
| **Frontend** | `npx serve` | `http://localhost:3000` |

### Troubleshooting Tips

* **Port 5000 busy?** Use the `taskkill` command we discussed earlier to clear it.
* **White screen?** Open the browser console (F12) to see if there are connection errors to the backend.
* **Missing .env?** Ensure your `backend/.env` file exists and contains the correct `PORT=5000` and `MONGODB_URI`.

Would you like me to explain how to create an admin user in the database so you can test the `/api/appointments` endpoint?

[MERN Stack Project Setup Guide](https://www.youtube.com/watch?v=7CqJlxBYj-M)
This video provides a visual walkthrough of setting up a MERN (MongoDB, Express, React, Node) stack project, which follows the same architecture as your healthcare application.