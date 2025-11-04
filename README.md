# 📚 Study Material Sharing System

A web-based platform for educators and students to share and access study materials, notes, and educational resources.

![Java](https://img.shields.io/badge/Java-11-orange)
![Jakarta EE](https://img.shields.io/badge/Jakarta%20EE-10-blue)
![MySQL](https://img.shields.io/badge/MySQL-8.0-blue)
![Docker](https://img.shields.io/badge/Docker-Ready-blue)

---

## ✨ Features

### For Students/Users
- 📖 **Browse Materials** - Access study materials by category
- 🔍 **Search & Filter** - Find materials quickly with search functionality
- 📥 **View Materials** - View PDF documents directly in browser
- 👤 **User Registration** - Create account and manage profile

### For Teachers/Admins
- 📤 **Upload Materials** - Share educational content with students
- ✅ **Approval System** - Review and approve user-submitted materials
- 🗑️ **Content Management** - Delete inappropriate or outdated materials
- 📊 **Dashboard** - View recent uploads and manage content

### Technical Features
- 🎨 **Modern UI** - Clean, attractive blue-cyan color scheme
- 🔐 **Secure Authentication** - Session-based user authentication
- 📱 **Responsive Design** - Works on desktop and mobile devices
- 🐳 **Docker Support** - Easy deployment with Docker
- ☁️ **Cloud Ready** - Configured for cloud deployment

---

## 🛠️ Technology Stack

- **Backend:** Java 11, Jakarta Servlets
- **Frontend:** JSP, HTML5, CSS3, JavaScript
- **Database:** MySQL 8.0
- **Build Tool:** Maven
- **Server:** Apache Tomcat 9
- **Containerization:** Docker

---

## 📋 Prerequisites

- Java JDK 11 or higher
- Maven 3.6+
- MySQL 8.0+
- Docker & Docker Compose (for containerized deployment)
- Git

---

## 🚀 Quick Start

### Option 1: Local Development

1. **Clone the repository**
   ```bash
   git clone https://github.com/YOUR_USERNAME/study-material-sharing-system.git
   cd study-material-sharing-system
   ```

2. **Set up MySQL Database**
   ```bash
   mysql -u root -p < database_setup_complete.sql
   ```

3. **Build the project**
   ```bash
   mvn clean package
   ```

4. **Deploy to Tomcat**
   - Copy `target/*.war` to Tomcat's `webapps` folder
   - Start Tomcat
   - Access at `http://localhost:8080`

### Option 2: Docker (Recommended)

1. **Clone the repository**
   ```bash
   git clone https://github.com/YOUR_USERNAME/study-material-sharing-system.git
   cd study-material-sharing-system
   ```

2. **Run with Docker Compose**
   ```bash
   docker-compose up --build
   ```

3. **Access the application**
   - Open browser: `http://localhost:8080`
   - Database initializes automatically

---

## 📦 Deployment

### Deploy to Railway (Recommended)

Railway supports MySQL and offers easy deployment:

1. Push code to GitHub
2. Sign up at [Railway](https://railway.app)
3. Create new project from GitHub repo
4. Add MySQL database
5. Configure environment variables
6. Deploy!

See [DEPLOYMENT.md](DEPLOYMENT.md) for detailed instructions.

### Deploy to Render

Render requires external MySQL (free tier uses PostgreSQL):

1. Push code to GitHub
2. Sign up at [Render](https://render.com)
3. Create web service from GitHub repo
4. Set up external MySQL database
5. Configure environment variables
6. Deploy!

---

## 🗄️ Database Schema

The application uses the following main tables:

- **users** - User accounts (students, teachers, admins)
- **categories** - Material categories (Math, Science, etc.)
- **study_materials** - Uploaded materials and metadata
- **approvals** - Material approval workflow

---

## 🔧 Configuration

### Environment Variables

```bash
DB_HOST=localhost          # Database host
DB_PORT=3306              # Database port
DB_NAME=study_material_db # Database name
DB_USER=root              # Database username
DB_PASSWORD=              # Database password
```

### Default Admin Account

After database initialization:
- **Username:** admin
- **Password:** admin123
- **Role:** Admin

⚠️ **Change the default password after first login!**

---

## 📸 Screenshots

### Homepage
Modern landing page with feature highlights

### Dashboard
User dashboard with recent materials and search functionality

### Browse Categories
Visual category browser with folder icons

### Material Viewer
Built-in PDF viewer with security features

---

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

---

## 📝 License

This project is open source and available under the [MIT License](LICENSE).

---

## 👨‍💻 Author

Created with ❤️ by Yash

---

## 🐛 Known Issues

- File upload size limited by server configuration
- PDF-only preview support (other formats show download option)
- Free tier deployments may sleep after inactivity

---

## 🔮 Future Enhancements

- [ ] Support for more file formats (DOCX, PPTX)
- [ ] User ratings and comments
- [ ] Material recommendations
- [ ] Email notifications
- [ ] Advanced search filters
- [ ] User profiles with avatars
- [ ] Material versioning
- [ ] API for mobile apps

---

## 📞 Support

For support, email your-email@example.com or open an issue in the GitHub repository.

---

## 🙏 Acknowledgments

- Jakarta EE community
- Apache Tomcat team
- MySQL developers
- All contributors

---

**⭐ If you find this project useful, please consider giving it a star!**
