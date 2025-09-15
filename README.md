# 📚 Workshop Management System (WMS)

A comprehensive full-stack platform for managing digital capacity building workshops conducted by ICTA Capacity Building Pillar. The system streamlines the entire workshop lifecycle from planning and registration to execution and evaluation.

## 🌟 Table of Contents
- [System Overview](#-system-overview)
- [Technical Architecture](#-technical-architecture)
- [Key Features](#-key-features)
- [System Requirements](#-system-requirements)
- [Installation Guide](#-installation-guide)
- [Configuration](#-configuration)
- [User Roles and Permissions](#-user-roles-and-permissions)
- [Data Flow](#-data-flow)
- [API Documentation](#-api-documentation)
- [Development Setup](#-development-setup)
- [Testing](#-testing)
- [Deployment](#-deployment)
- [Troubleshooting](#-troubleshooting)
- [Support](#-support)
- [License](#-license)

## 🌐 System Overview

The Workshop Management System (WMS) is a comprehensive platform designed specifically for ICTA's Capacity Building Pillar to manage digital capacity building workshops. The system provides end-to-end management of workshops, including participant registration, session management, attendance tracking, materials distribution, and feedback collection.

## 🏗️ Technical Architecture

### Backend
- **Framework**: Django 4.2+ with Django REST Framework
- **Database**: MySQL
- **Authentication**: JWT with Knox
- **API Documentation**: Swagger/OpenAPI
- **Storage**: AWS S3 for media files (production)
- **Asynchronous Tasks**: Celery with Redis

### Frontend (Web Interface)
- **Framework**: Flutter
- **State Management**: Provider
- **UI Components**: Material-UI
- **Real-time Updates**: WebSockets

### Mobile Application
- **Framework**: Flutter (cross-platform)
- **State Management**: Provider
- **Authentication**: JWT

## ✨ Key Features

### 🎯 Core Functionality
- Multi-role access control (Admin, Trainer, Participant)
- Workshop lifecycle management
- Real-time notifications
- Responsive web interface
- Cross-platform mobile application

### 👥 Participant Features
- Workshop discovery and registration
- Personal dashboard
- Session reminders and calendar integration
- Digital attendance via QR codes
- Feedback submission
- Q&A with trainers
- Access to workshop materials

### 👨‍🏫 Trainer Features
- Session management
- Real-time attendance tracking
- Participant management
- Q&A moderation
- Session materials upload and management
- Performance analytics

### 👨‍💼 Administrator Features
- Workshop creation and management
- User management and role assignment
- Comprehensive analytics and reporting
- System configuration
- Bulk operations
- Data export/import

## 💻 System Requirements

### Development Environment
- Python 3.9+
- Node.js 16+
- Flutter 3.0+
- MySQL

### Production Environment
- Ubuntu 20.04 LTS / CentOS 8
- Nginx/Apache
- Gunicorn/Daphne
- MySQL
- AWS S3 (for media storage)

## 🚀 Installation Guide

### Prerequisites
1. Install Python 3.9+ from [python.org](https://www.python.org/downloads/)
2. Install Node.js 16+ from [nodejs.org](https://nodejs.org/)
3. Install MySQL from [mysql.org](https://www.mysql.org/download/)
4. Install Flutter for mobile development

### Backend Setup

1. **Clone the repository**
   ```bash
   git clone https://github.com/your-organization/workshop-management-system.git
   cd workshop_management_system/backend
   ```

2. **Create and activate virtual environment**
   ```bash
   python -m venv venv
   source venv/bin/activate  # On Windows: .\venv\Scripts\activate
   ```

3. **Install dependencies**
   ```bash
   pip install -r requirements.txt
   ```

4. **Set up environment variables**
   Create a `.env` file in the backend directory with the following variables:
   ```env
   DEBUG=True
   SECRET_KEY=your-secret-key
   DATABASE_URL=mysql://user:password@localhost:3306/wms_db
   ALLOWED_HOSTS=localhost,127.0.0.1
   CORS_ALLOWED_ORIGINS=http://localhost:3000,http://localhost:8000
   ```

5. **Run migrations**
   ```bash
   python manage.py migrate
   ```

6. **Create superuser**
   ```bash
   python manage.py createsuperuser
   ```

7. **Run the development server**
   ```bash
   python manage.py runserver
   ```

### Frontend Setup (Web Interface)

1. **Navigate to the frontend directory**
   ```bash
   cd ../web-interface
   ```

2. **Install dependencies**
   ```bash
   npm install
   ```

3. **Start the development server**
   ```bash
   npm start
   ```

### Mobile App Setup (Optional)

1. **Navigate to the mobile app directory**
   ```bash
   cd ../mobile-app
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

## ⚙️ Configuration

### Backend Configuration
Edit the `settings.py` file or use environment variables to configure:
- Database settings
- Authentication methods
- Email settings
- Storage backends
- CORS settings
- Cache configuration

### Frontend Configuration
Edit the `src/config.js` file to configure:
- API endpoints
- Theme settings
- Feature flags
- Internationalization settings

## 👥 User Roles and Permissions

### Administrator
- Full system access
- User management
- Workshop management
- System configuration

### Trainer
- Manage assigned workshops
- Track attendance
- Upload materials
- Moderate Q&A

### Participant
- Register for workshops
- View workshop details
- Submit feedback
- Access materials

## 🔄 Data Flow

1. **Workshop Creation**
   - Admin creates workshop with details
   - System notifies trainers
   - Workshop becomes visible to participants

2. **Registration**
   - Participant registers for workshop
   - System sends confirmation
   - Admin/Trainer receives notification

3. **Session Management**
   - Trainer starts session
   - System generates QR code
   - Participants scan to mark attendance

4. **Post-Session**
   - Participants submit feedback
   - System generates reports
   - Admin reviews analytics

## 📚 API Documentation

API documentation is available at `/redoc/` when running the development server. The API follows RESTful principles and uses JWT for authentication.

### Authentication
```http
POST /auth/login/
Content-Type: application/json

{
    "username": "user@example.com",
    "password": "yourpassword"
}
```

## 🛠 Development Setup

### Backend Development
1. Install development dependencies:
   ```bash
   pip install -r requirements-dev.txt
   ```

2. Run tests:
   ```bash
   python manage.py test
   ```

3. Run with debug tools:
   ```bash
   python -m debugpy --listen 0.0.0:5678 manage.py runserver 0.0.0.0:8000
   ```

### Frontend Development
1. Install development dependencies:
   ```bash
   npm install --save-dev
   ```

2. Run development server with hot reload:
   ```bash
   npm run dev
   ```

## 🧪 Testing

### Backend Tests
```bash
python manage.py test
```

### Frontend Tests
```bash
npm test
```

### End-to-End Tests
```bash
npx cypress open
```

## 🚀 Deployment

### Production Deployment
1. Set up production environment variables
2. Configure web server (Nginx/Apache)
3. Set up Gunicorn
4. Configure SSL certificates
5. Set up monitoring and logging

### Docker Deployment
```bash
docker-compose up --build
```

## 🐛 Troubleshooting

### Common Issues
1. **Database Connection Issues**
   - Verify database credentials
   - Check if PostgreSQL is running
   - Ensure the database exists and user has permissions

2. **CORS Errors**
   - Check CORS settings in Django
   - Verify frontend is using the correct API URL

3. **Static Files Not Loading**
   - Run `python manage.py collectstatic`
   - Check web server configuration

##  License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

---

**Developed by** ICTA Capacity Building Pillar  
**Version**: 1.0.0  
**Last Updated**: September 2023

### For Administrators

#### 1. Creating a New Workshop
1. Log in as an administrator
2. Go to "Workshop Management"
3. Click "Create New Workshop"
4. Fill in workshop details
5. Add sessions and assign trainers
6. Publish the workshop

## 💻 System Requirements

### For Users
- Web browser (Chrome, Firefox, Safari, or Edge)
- Internet connection
- For best experience: 1024x768 screen resolution or higher

### For Server
- Python 3.8+
- Django 3.2+
- MySQL

## 🛠 Installation

### Prerequisites
- Python 3.8 or higher
- pip (Python package installer)
- Virtual environment (recommended)

### Step 1: Clone the Repository
```bash
git clone https://github.com/username/workshop-management-system.git
cd workshop-management-system
```

### Step 2: Set Up a Virtual Environment
#### Windows:
```bash
python -m venv venv
venv\Scripts\activate
```
#### macOS/Linux:
```bash
python3 -m venv venv
source venv/bin/activate
```

### Step 3: Install Dependencies
```bash
pip install -r requirements.txt
```

### Step 4: Configure Database
1. Create a MySQL database:
```sql
CREATE DATABASE workshop_db;
```
2. Update `settings.py` with your database credentials:
```python
DATABASES = {
    'default': {
        'ENGINE': 'django.db.backends.mysql',
        'NAME': 'workshop_db',
        'USER': 'root',
        'PASSWORD': 'password',
        'HOST': 'localhost',
        'PORT': '3306',
    }
}
```

### Step 5: Apply Migrations
```bash
python manage.py makemigrations
python manage.py migrate
```

### Step 6: Create a Superuser (Optional)
```bash
python manage.py createsuperuser
```

### Step 7: Run the Development Server
```bash
python manage.py runserver
```
Access the application at `http://127.0.0.1:8000/`

> **Note:**  
> If you are running the frontend (Flutter web or JavaScript) in the browser, you may get a `ClientException: Failed to fetch` error when trying to access `http://127.0.0.1:8000/api/...`.  
> This is usually due to CORS (Cross-Origin Resource Sharing) restrictions or the backend server not being accessible from the browser.
>
> **To fix this:**
> - Make sure your Django server is running and accessible from your browser.
> - Set `ALLOWED_HOSTS = ['*']` in your Django `settings.py` for development.
> - Install and add `django-cors-headers` to your Django project:
>   ```bash
>   pip install django-cors-headers
>   ```
>   Add `'corsheaders'` to `INSTALLED_APPS` and add the following to your `settings.py`:
>   ```python
>   MIDDLEWARE = [
>       'corsheaders.middleware.CorsMiddleware',
>       # ...existing middleware...
>   ]
>   CORS_ALLOW_ALL_ORIGINS = True  # For development only!
>   ```
> - If running on a real device or different machine, use your actual IP address instead of `127.0.0.1` in both backend and frontend configs.
> - Restart your Django server after making these changes.


## Workshop Session Dashboard

The system provides a dashboard for each session, showing:
- Registered and attended participant counts and percentages
- Average feedback rating
- Impact summary (from participant feedback)
- Suggestions for future improvements

Access the dashboard from the admin session list.

## Deployment
For production deployment:
- Use a WSGI server like Gunicorn
- Configure `DEBUG = False` in `settings.py`
- Set up `ALLOWED_HOSTS`

## License
This project is licensed under the MIT License. See `LICENSE` for details.

## Author
[P.R.P. Dhananjaya Bandara](https://github.com/DhananjayaBandara)

## Contributions
Contributions are welcome! Feel free to submit a pull request or report issues.



