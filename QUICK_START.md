# Quick Start Guide

Welcome to your Java mastery journey! This guide will get you set up in under 30 minutes.

---

## Day 1: Environment Setup (30 minutes)

### Step 1: Install Java Development Kit (JDK 21)

#### Option A: Using SDKMAN (Recommended for Mac/Linux)
```bash
# Install SDKMAN
curl -s "https://get.sdkman.io" | bash
source "$HOME/.sdkman/bin/sdkman-init.sh"

# Install Java 21 (LTS)
sdk install java 21.0.1-open

# Verify installation
java -version
# Should show: openjdk version "21.0.1"
```

#### Option B: Direct Download
- Visit [Adoptium](https://adoptium.net/)
- Download OpenJDK 21 (LTS) for your OS
- Install and add to PATH

### Step 2: Install IntelliJ IDEA

#### Download
- [IntelliJ IDEA Community Edition](https://www.jetbrains.com/idea/download/) (Free)
- Or Ultimate Edition (30-day trial, then paid)

#### First Launch Setup
1. Open IntelliJ IDEA
2. Install plugins:
   - Lombok (for reducing boilerplate)
   - SonarLint (code quality)
   - GitToolBox (enhanced git integration)
3. Configure JDK: File → Project Structure → SDKs → Add JDK → Select Java 21

### Step 3: Install Maven

#### Using SDKMAN
```bash
sdk install maven 3.9.6
mvn --version
```

#### Or use Maven Wrapper (recommended for projects)
Maven wrapper will be included in each project, no separate install needed.

### Step 4: Install Docker Desktop

#### Mac
```bash
# Using Homebrew
brew install --cask docker

# Or download from https://www.docker.com/products/docker-desktop
```

#### Windows/Linux
- Download from [Docker Desktop](https://www.docker.com/products/docker-desktop)

#### Verify
```bash
docker --version
docker-compose --version
```

### Step 5: Install PostgreSQL & Redis (via Docker)

Create a `docker-compose.yml` for development databases:

```yaml
version: '3.8'

services:
  postgres:
    image: postgres:16
    container_name: dev-postgres
    environment:
      POSTGRES_USER: devuser
      POSTGRES_PASSWORD: devpass
      POSTGRES_DB: wallet_dev
    ports:
      - "5432:5432"
    volumes:
      - postgres-data:/var/lib/postgresql/data

  redis:
    image: redis:7-alpine
    container_name: dev-redis
    ports:
      - "6379:6379"
    volumes:
      - redis-data:/data

volumes:
  postgres-data:
  redis-data:
```

Start the services:
```bash
docker-compose up -d
```

### Step 6: Install API Testing Tools

#### Postman (GUI)
- Download from [postman.com](https://www.postman.com/downloads/)

#### Or HTTPie (CLI)
```bash
# Mac
brew install httpie

# Usage
http GET localhost:8080/api/health
```

### Step 7: Git Configuration

```bash
# Set your identity
git config --global user.name "Your Name"
git config --global user.email "your.email@example.com"

# Set default branch name
git config --global init.defaultBranch main

# Use VS Code or preferred editor for commits
git config --global core.editor "code --wait"

# Enable helpful colors
git config --global color.ui auto
```

### Step 8: Create Your First Spring Boot Project

#### Using Spring Initializr (Web)
1. Visit [start.spring.io](https://start.spring.io/)
2. Configure:
   - Project: Maven
   - Language: Java
   - Spring Boot: 3.2.x (latest stable)
   - Java: 21
   - Dependencies: Spring Web, Spring Data JPA, PostgreSQL Driver, Lombok
3. Click "Generate" and extract to `phase3-spring/basics/first-app`

#### Or Using Command Line
```bash
curl https://start.spring.io/starter.zip \
  -d type=maven-project \
  -d language=java \
  -d bootVersion=3.2.0 \
  -d baseDir=first-spring-app \
  -d groupId=com.javalearner \
  -d artifactId=first-spring-app \
  -d name=FirstSpringApp \
  -d packageName=com.javalearner.firstapp \
  -d packaging=jar \
  -d javaVersion=21 \
  -d dependencies=web,data-jpa,postgresql,lombok \
  -o first-spring-app.zip

unzip first-spring-app.zip
cd first-spring-app
```

#### Or Using IntelliJ IDEA
1. File → New → Project
2. Select "Spring Initializr"
3. Configure as above
4. Click "Create"

### Step 9: Your First "Hello World" API

Navigate to your Spring Boot project and create a controller:

**src/main/java/com/javalearner/firstapp/controller/HealthController.java**
```java
package com.javalearner.firstapp.controller;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

import java.time.LocalDateTime;
import java.util.Map;

@RestController
public class HealthController {

    @GetMapping("/health")
    public Map<String, Object> health() {
        return Map.of(
            "status", "UP",
            "timestamp", LocalDateTime.now(),
            "message", "Hello from my first Spring Boot app!"
        );
    }
}
```

Run the application:
```bash
./mvnw spring-boot:run
```

Test it:
```bash
curl http://localhost:8080/health
```

Expected response:
```json
{
  "status": "UP",
  "timestamp": "2025-10-22T10:30:00",
  "message": "Hello from my first Spring Boot app!"
}
```

### Step 10: Initialize Git Repository

```bash
cd /Users/benjamin/Desktop/javaProjects/javaLearner
git init
git add .
git commit -m "feat: initial project setup with roadmap and structure"
```

Create `.gitignore`:
```bash
cat > .gitignore << 'EOF'
# Maven
target/
!.mvn/wrapper/maven-wrapper.jar
.mvn/
pom.xml.tag
pom.xml.releaseBackup
pom.xml.versionsBackup
pom.xml.next
release.properties
dependency-reduced-pom.xml

# IntelliJ IDEA
.idea/
*.iml
*.iws
*.ipr
out/

# Eclipse
.classpath
.project
.settings/

# VS Code
.vscode/

# macOS
.DS_Store

# Logs
*.log

# Secrets (NEVER commit these!)
*.env
application-secrets.yml
keystore.jks
*.key
*.pem

# Temporary files
*.swp
*.swo
*~
EOF
```

---

## Day 2: Verify Your Setup (30 minutes)

### Checklist

Run through this checklist to ensure everything works:

```bash
# 1. Java version
java -version
# Expected: openjdk version "21.0.1" or similar

# 2. Maven version
mvn --version
# Expected: Maven 3.9.x or higher

# 3. Docker running
docker ps
# Expected: List of running containers (postgres, redis)

# 4. PostgreSQL connection
docker exec -it dev-postgres psql -U devuser -d wallet_dev -c "SELECT version();"
# Expected: PostgreSQL version info

# 5. Redis connection
docker exec -it dev-redis redis-cli PING
# Expected: PONG

# 6. Spring Boot app running
# In your first-spring-app directory:
./mvnw spring-boot:run &
sleep 10
curl http://localhost:8080/health
# Expected: JSON with status "UP"

# Kill the app
pkill -f "spring-boot"
```

### If Everything Works

✅ **Congratulations!** You're ready to start Day 3.

Update your `PROGRESS_TRACKER.md`:
```markdown
### Day 1-2: Environment Setup

**Completion Date**: [TODAY'S DATE]

**What I Set Up**:
- JDK 21 installed and verified
- IntelliJ IDEA configured
- Docker with PostgreSQL and Redis running
- First Spring Boot app created and tested
- Git repository initialized

**Challenges Faced**:
[Note any issues you encountered]

**Status**: ✅ COMPLETE
```

---

## Day 3: Start Core Java Learning

Tomorrow, you'll begin Phase 1: Core Java. Your first exercise will be understanding Java's Integer caching mechanism.

### Preview: Day 3 Exercise

Create `phase1-core/collections/Day03_IntegerCache.java`:

```java
public class Day03_IntegerCache {
    public static void main(String[] args) {
        // Integer caching demonstration
        Integer a = 127;
        Integer b = 127;
        System.out.println("a == b: " + (a == b)); // true (cached)

        Integer c = 128;
        Integer d = 128;
        System.out.println("c == d: " + (c == d)); // false (not cached)

        // Your task: Implement your own cache
        // See instructions in JAVA_MASTERY_ROADMAP.md Day 3
    }
}
```

---

## Troubleshooting

### Issue: Java version not found
**Solution**: Ensure Java is in your PATH
```bash
echo $JAVA_HOME
# Should point to your JDK installation
export JAVA_HOME=/path/to/your/jdk21
export PATH=$JAVA_HOME/bin:$PATH
```

### Issue: Docker containers won't start
**Solution**: Check if ports are already in use
```bash
# Check what's using port 5432
lsof -i :5432

# If something is using it, either stop it or change the port in docker-compose.yml
```

### Issue: Spring Boot app fails to start
**Solution**: Check if PostgreSQL is running
```bash
docker ps | grep postgres
# Should show running postgres container
```

### Issue: Maven build fails
**Solution**: Clean and rebuild
```bash
./mvnw clean install
```

---

## Useful Commands Cheat Sheet

### Maven
```bash
./mvnw clean install     # Compile and test
./mvnw test              # Run tests only
./mvnw spring-boot:run   # Run Spring Boot app
./mvnw clean             # Clean build artifacts
./mvnw dependency:tree   # Show dependency tree
```

### Docker
```bash
docker-compose up -d           # Start services in background
docker-compose down            # Stop services
docker-compose logs -f         # Follow logs
docker exec -it dev-postgres bash  # Enter postgres container
docker exec -it dev-redis redis-cli  # Open Redis CLI
```

### Git
```bash
git status                     # Check status
git add .                      # Stage all changes
git commit -m "feat: xyz"      # Commit with message
git log --oneline --graph      # View commit history
git diff                       # Show unstaged changes
```

### IntelliJ IDEA Shortcuts

| Action | Mac | Windows/Linux |
|--------|-----|---------------|
| Run | ⌃R | Shift+F10 |
| Debug | ⌃D | Shift+F9 |
| Find | ⌘F | Ctrl+F |
| Go to Class | ⌘O | Ctrl+N |
| Generate Code | ⌘N | Alt+Insert |
| Format Code | ⌘⌥L | Ctrl+Alt+L |
| Optimize Imports | ⌃⌥O | Ctrl+Alt+O |

---

## What's Next?

1. ✅ Complete this setup (Days 1-2)
2. 📚 Read [JAVA_MASTERY_ROADMAP.md](./JAVA_MASTERY_ROADMAP.md) Day 3 section
3. 💻 Start your first exercise (IntegerCache)
4. 📝 Update [PROGRESS_TRACKER.md](./PROGRESS_TRACKER.md) daily

---

## Resources for Day 1-2

### Documentation
- [Java SE 21 Docs](https://docs.oracle.com/en/java/javase/21/)
- [Spring Boot Getting Started](https://spring.io/guides/gs/spring-boot/)
- [Maven User Guide](https://maven.apache.org/guides/index.html)

### Communities
- [r/learnjava](https://reddit.com/r/learnjava) - Beginner-friendly
- [Java Discord](https://discord.gg/java) - Real-time help
- [Stack Overflow - Java](https://stackoverflow.com/questions/tagged/java)

### Video Tutorials (Optional)
- [Java Full Course by Amigoscode](https://www.youtube.com/watch?v=Qgl81fPcLc8)
- [Spring Boot Tutorial by in28minutes](https://www.youtube.com/watch?v=35EQXmHKZYs)

---

## Need Help?

If you get stuck:
1. Check the [Troubleshooting](#troubleshooting) section above
2. Google the error message (90% of issues are already solved on Stack Overflow)
3. Ask in [r/learnjava](https://reddit.com/r/learnjava)
4. Review the official documentation

---

## Commit Your Setup

Once everything is working, commit your setup:

```bash
git add .
git commit -m "feat: complete environment setup (Day 1-2)

- Installed JDK 21, Maven, Docker
- Set up PostgreSQL and Redis containers
- Created first Spring Boot app with /health endpoint
- Initialized project structure for 90-day plan
- All setup verification tests passed
"

# Optional: Create a GitHub repo and push
git remote add origin https://github.com/yourusername/javaLearner.git
git branch -M main
git push -u origin main
```

---

**You're all set! Time to start your journey. See you on Day 3!** 🚀

---

*Last Updated*: 2025-10-22
