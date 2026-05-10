# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

**ssml1ro4** — Campus Activity Management System. A Java SSM (Spring + Spring MVC + MyBatis-Plus) web application with Vue.js frontends. Manages student activities, venue bookings, voting, forums, news, achievements, event registration, and sponsor enterprises.

## Development Commands

### Backend (Java/SSM)

```bash
# Run with embedded Tomcat 7
mvn tomcat7:run

# Build WAR file
mvn clean package
```

Backend serves at `http://localhost:8080/ssml1ro4` by default.

### Frontend - Admin Panel (Vue 2, Vue CLI)

Located in `src/main/webapp/admin/`:

```bash
cd src/main/webapp/admin
npm install    # first time only
npm run serve  # dev server on port 8081
npm run build  # production build
```

### Frontend - Student Portal (Vue 3, Vite)

Located in `src/main/webapp/front-vue3/`:

```bash
cd src/main/webapp/front-vue3
npm install    # first time only
npm run dev    # dev server
npm run build  # production build
```

### Quick Start

Run `run_all.bat` on Windows to start both backend and admin frontend simultaneously.

### Database

- MySQL database: `ssml1ro4` (schema in `ssml1ro4.sql`)
- Connection configured in `src/main/resources/config.properties`
- Default: `root` / `123456` on `127.0.0.1:3306`

## Architecture

### Tech Stack

- **Backend**: Spring 5.0 + Spring MVC + MyBatis-Plus 2.3
- **Connection Pool**: Druid 1.1
- **JSON**: FastJson 1.2.8 + Jackson
- **Database**: MySQL 8.x (also supports SQL Server)
- **Build**: Maven, WAR packaging, Java 8
- **Admin Frontend**: Vue 2 + Element UI + Vue CLI
- **Student Frontend**: Vue 3 + Element Plus + Vite

### Backend Layer Structure

```
com.controller/    — REST controllers (@RestController), one per domain entity
com.service/       — Service interfaces
com.service.impl/  — Service implementations (extend MyBatis-Plus ServiceImpl)
com.dao/           — MyBatis Mapper interfaces
com.entity/        — JPA-style entity classes (@TableName)
com.entity.model/  — Model DTOs for form data
com.entity.view/   — View DTOs (Entity + joined data via MyBatis XML)
com.entity.vo/     — Value Objects for API responses
com.annotation/    — Custom annotations (@IgnoreAuth, @LoginUser, @APPLoginUser)
com.config/        — MyBatis-Plus meta object handler
com.interceptor/   — Token-based authorization interceptor
com.utils/         — Utilities (R, PageUtils, MPUtil, MD5Util, ValidatorUtils, etc.)
com.model.enums/   — Enumerations
```

### Key Patterns

**Controller Pattern**: Each controller follows a standard CRUD template with these endpoints:
- `/login`, `/register`, `/logout`, `/session`, `/resetPass` — auth endpoints (marked `@IgnoreAuth`)
- `/page` — paginated list (backend, with auth)
- `/list` — paginated list (frontend, with auth)
- `/lists` — non-paginated list
- `/info/{id}`, `/detail/{id}` — single record detail
- `/save`, `/add` — create (save for backend, add for frontend)
- `/update` — update
- `/delete` — batch delete
- `/query` — single record query
- `/remind/{columnName}/{type}` — reminder/count endpoint

**Response Format**: All controllers return `R` (a HashMap wrapper):
```json
{ "code": 0, "msg": "...", "data": ... }
```
Use `R.ok()` for success, `R.error(msg)` for failure.

**Authentication**: Token-based via `AuthorizationInterceptor`. Token passed in `Token` header. Methods annotated with `@IgnoreAuth` skip validation. Excluded paths configured in `spring-mvc.xml`.

**MyBatis-Plus**: Uses `EntityWrapper` for dynamic query building. `MPUtil` provides helper methods (`likeOrEq`, `between`, `sort`). Pagination via `PageUtils`. Service implementations extend `ServiceImpl<Dao, Entity>` inheriting standard CRUD.

**MyBatis XML Mappers**: Located in `src/main/resources/mapper/`. Used for complex queries, View objects with JOINs, and custom SQL not covered by MyBatis-Plus auto-generated methods.

### Static Resources

- `/admin/` — Admin panel (Vue 2 build)
- `/front-vue3/` — Student portal (Vue 3 build)
- `/upload/` — User uploaded files
- `/resources/` — General static assets

### Domain Entities

| Entity | Description |
|---|---|
| Xuesheng | Student user (login via 学号/student number) |
| Huodongxinxi | Activity information |
| Huodongbaoming | Activity registration |
| Huodongcanyurenyuan | Activity participants |
| Huodongjingfei | Activity funding |
| Huodongpingjia | Activity evaluation |
| Changdi | Venue |
| ChengguoZhanshi | Achievement showcase |
| ChengguoPinglun | Achievement comments |
| ForumBankuai | Forum sections |
| ForumTiezi | Forum threads |
| ToupiaoHuodong | Voting activity |
| ToupiaoXuanxiang | Voting options |
| ToupiaoJilu | Voting records |
| Xinwengao | News articles |
| Xitonggonggao | System announcements |
| Zanzhuqiye | Sponsor enterprises |
| Messages | Messages |
| Config | System configuration |
| Token | Auth tokens |
