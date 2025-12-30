

\# 📝 Full Stack Todo Application



A basic \*\*full-stack Todo application\*\* built using \*\*Flutter (Web)\*\* for the frontend, \*\*Node.js + Express\*\* for the backend, and \*\*MongoDB (Community Server)\*\* for the database.  

All backend APIs are tested using \*\*Postman\*\*.



---



\## 🚀 Tech Stack



\### Frontend

\- Flutter (Web)

\- Dart

\- HTTP package



\### Backend

\- Node.js

\- Express.js

\- Mongoose



\### Database

\- MongoDB Community Server (Local)



\### Tools

\- VS Code

\- Postman

\- MongoDB Compass

\- Git Bash



---



\## 📂 Project Structure



```



todo-fullstack/

│

├── backend/

│   ├── src/

│   │   ├── controllers/

│   │   │   └── todoController.js

│   │   ├── models/

│   │   │   └── Todo.js

│   │   ├── routes/

│   │   │   └── todoRoutes.js

│   │   └── app.js

│   ├── .env

│   └── package.json

│

├── frontend/

│   ├── lib/

│   │   ├── models/

│   │   │   └── todo\_model.dart

│   │   ├── services/

│   │   │   └── api\_service.dart

│   │   ├── screens/

│   │   │   └── todo\_screen.dart

│   │   └── main.dart

│   └── pubspec.yaml

│

└── README.md



````



---



\## 🔧 Backend Setup



\### 1️⃣ Navigate to backend folder

```bash

cd backend

````



\### 2️⃣ Install dependencies



```bash

npm install

```



\### 3️⃣ Create `.env` file



```env

MONGO\_URI=mongodb://127.0.0.1:27017/todoDB

PORT=5000

```



\### 4️⃣ Start backend server



```bash

npm run dev

```



You should see:



```

Server running on port 5000

MongoDB Connected

```



---



\## 🌐 API Endpoints



| Method | Endpoint         | Description       |

| ------ | ---------------- | ----------------- |

| POST   | `/api/todos`     | Create a new todo |

| GET    | `/api/todos`     | Fetch all todos   |

| PUT    | `/api/todos/:id` | Update a todo     |

| DELETE | `/api/todos/:id` | Delete a todo     |



---



\## 🧪 API Testing (Postman)



All endpoints were tested using \*\*Postman\*\*.



\### Example – Create Todo



```

POST http://localhost:5000/api/todos

```



```json

{

&nbsp; "title": "Learn Full Stack Development"

}

```



---



\## 🎨 Frontend Setup (Flutter Web)



\### 1️⃣ Navigate to frontend folder



```bash

cd frontend

```



\### 2️⃣ Install dependencies



```bash

flutter pub get

```



\### 3️⃣ Run Flutter Web



```bash

flutter run -d chrome

```



---



\## 🔗 Frontend ↔ Backend Connection



\* Flutter Web runs on \*\*Chrome\*\*

\* Backend runs on \*\*localhost:5000\*\*

\* API base URL used in Flutter:



```dart

http://localhost:5000/api/todos

```



---



\## ✅ Features



\* Add a todo

\* View all todos

\* Mark todo as completed

\* Delete a todo

\* Persistent storage using MongoDB



---



\## 🧠 Learning Outcomes



\* REST API design using Express

\* MongoDB CRUD operations with Mongoose

\* API testing using Postman

\* Flutter Web API integration

\* MVC architecture in backend



---



\## 🎤 Interview Explanation



> “I built a full-stack Todo application where Flutter Web acts as the frontend, Node.js with Express provides REST APIs, and MongoDB Community Server stores data. I tested all APIs using Postman and connected the frontend using HTTP requests.”



---



\## 📌 Future Enhancements



\* User authentication

\* Deployment to cloud

\* UI improvements

\* Pagination and search



---



\## 👤 Author



\*\*Thoram Prasanna\*\*



---







