
# UltraASP - Enterprise ASP Framework

A modern, enterprise-grade **Classic ASP (VBScript) framework** designed for structured, secure, and scalable web application development on IIS.

This project brings architectural patterns from modern frameworks (MVC, middleware, services, routing, ORM, security layers) into the Classic ASP ecosystem.

---

## 🚀 Features

### Architecture
- Front Controller (`index.asp`)
- MVC pattern (Controllers, Views, Core)
- Modular bootstrap pipeline
- Explicit routing (secure, no ExecuteGlobal)
- Service container (basic DI pattern)
- Centralized configuration

### Security
- Session authentication
- CSRF token helpers
- XSS protection helpers
- Secure routing
- JWT module (token-based auth)
- Protected admin routes via middleware

### Backend Capabilities
- Database layer using ADO
- ORM-style helpers (`Find`, `All`)
- Logging system (file-based)
- Caching via Application object
- REST API endpoints
- Middleware pipeline
- Centralized error handling (404/500)

### Enterprise Tooling
- Admin dashboard scaffold
- API endpoints (`/api/users`, `/api/health`)
- Configurable environment
- IIS URL Rewrite support
- Extendable architecture for plugins, roles, migrations

---

## 📁 Project Structure

```
/
│   index.asp
│   web.config
│
├── core/
│   bootstrap.asp
│   config.asp
│   router.asp
│   controller.asp
│   db.asp
│   orm.asp
│   jwt.asp
│   cache.asp
│   logger.asp
│   middleware.asp
│   error.asp
│   security.asp
│   services.asp
│   view.asp
│
├── app/
│   ├── controllers/
│   │   home.asp
│   │   auth.asp
│   │   admin.asp
│   │   api.asp
│   │
│   └── views/
│       ├── home/
│       ├── auth/
│       ├── admin/
│       └── shared/
│
└── logs/
    app.log
```

---

## ⚙️ Requirements

- Windows Server / Windows OS
- IIS 7+
- Classic ASP enabled
- URL Rewrite Module (for clean URLs)
- ADODB provider (built-in on Windows)

---

## 🛠️ Installation

1. Download or clone this repository:
   ```bash
   git clone https://github.com/n-mahendra/ultraasp.git
   ```

2. Copy project to IIS web root:
   ```
   C:\inetpub\wwwroot\yourproject
   ```

3. Enable Classic ASP in IIS:
   - IIS Manager → Application Pool → Advanced Settings → Enable 32-bit apps (optional)
   - IIS Manager → Site → ASP → Enable ASP = True

4. Browse:
   ```
   http://localhost/
   ```

---

## 🔗 Example Routes

| URL | Description |
|------|--------------|
| `/` | Home page |
| `/home/index` | Home controller |
| `/auth/login` | Login page |
| `/admin/dashboard` | Protected admin |
| `/api/users` | Sample API endpoint |
| `/api/health` | Health check |

---

## 🔐 Authentication Example

Session-based:
```asp
Session("user") = "admin@example.com"
```

Middleware protects admin:
```asp
If InStr(Request.ServerVariables("URL"), "/admin") > 0 Then
    If Session("user") = "" Then Response.Redirect "/auth/login"
End If
```

---

## 📦 REST API Example

```
GET /api/users
Response:
[{"id":1}]
```

---

## 🧱 ORM Example

```asp
Set rs = Find("users", 1)
Response.Write rs("email")
```

```asp
Set rs = All("users")
```

---

## 🧾 Logging

Logs stored in:
```
/logs/app.log
```

Used via:
```asp
LogInfo "User logged in"
LogError "Database failed"
```

---

## 🛡️ Security Helpers

```asp
HtmlEncode(userInput)
GenerateCSRF()
ValidateCSRF()
```

---

## 📄 URL Rewrite (web.config)

Already included:
```xml
<rule name="all">
  <match url=".*"/>
  <action type="Rewrite" url="index.asp"/>
</rule>
```

---

## 🧠 Philosophy

This framework is designed for:
- Legacy modernization projects
- Enterprise intranet tools
- BPO / CRM / ERP systems
- Admin dashboards
- Internal portals
- Lightweight APIs
- Long-lifecycle applications

It brings **structure to Classic ASP** without losing its simplicity.

---

## 🛣️ Roadmap (Optional Enhancements)

- Full ORM with model classes
- Role-based ACL
- Migration system
- CLI deployment scripts (WSH)
- Swagger/OpenAPI generator
- Unit test harness
- Redis integration (via COM)
- Plugin system

---

## 📜 License

MIT License — free to use in commercial and private projects.

---

## 👤 Author

Built with ❤️ for engineers still powering critical systems on Classic ASP.

---

## ⭐ If this helped you

Give the project a star on GitHub and help keep Classic ASP alive.
