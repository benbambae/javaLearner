# Maven Guide for Java Learner Project

This project uses **Maven** as the build tool. This guide covers everything you need to know about using Maven effectively.

---

## Why Maven?

Maven is the most widely used build tool in enterprise Java development:

✅ **Convention over configuration** - Standard project structure
✅ **Dependency management** - Central repository (Maven Central)
✅ **Enterprise standard** - Used by most companies
✅ **Plugin ecosystem** - Rich ecosystem of plugins
✅ **POM (Project Object Model)** - Declarative configuration

---

## Maven Basics

### Project Structure

Maven enforces a standard directory structure:

```
my-project/
├── pom.xml                          # Project configuration
├── src/
│   ├── main/
│   │   ├── java/                    # Source code
│   │   │   └── com/javalearner/
│   │   └── resources/               # Config files, properties
│   └── test/
│       ├── java/                    # Test code
│       └── resources/               # Test resources
└── target/                          # Build output (generated)
```

### The pom.xml File

The heart of a Maven project. Contains:
- Project coordinates (groupId, artifactId, version)
- Dependencies
- Build configuration
- Plugins

---

## Essential Maven Commands

### Build Lifecycle

```bash
# Clean previous builds
./mvnw clean

# Compile source code
./mvnw compile

# Run tests
./mvnw test

# Package (create JAR/WAR)
./mvnw package

# Install to local repository (~/.m2/repository)
./mvnw install

# Full clean build
./mvnw clean install
```

### Spring Boot Specific

```bash
# Run Spring Boot application
./mvnw spring-boot:run

# Build executable JAR
./mvnw clean package spring-boot:repackage

# Run with specific profile
./mvnw spring-boot:run -Dspring-boot.run.profiles=dev
```

### Dependency Management

```bash
# Show dependency tree
./mvnw dependency:tree

# Analyze dependencies
./mvnw dependency:analyze

# Download sources
./mvnw dependency:sources

# Update dependencies
./mvnw versions:display-dependency-updates
```

### Useful Flags

```bash
# Skip tests
./mvnw clean install -DskipTests

# Run specific test
./mvnw test -Dtest=MyTest

# Offline mode (use cached dependencies)
./mvnw clean install -o

# Update snapshots
./mvnw clean install -U

# Verbose output
./mvnw clean install -X
```

---

## Maven Wrapper

This project uses the **Maven Wrapper** (`mvnw`), which:
- Automatically downloads correct Maven version
- Ensures everyone uses the same Maven version
- No need to install Maven separately

### Using Maven Wrapper

```bash
# Mac/Linux
./mvnw clean install

# Windows
mvnw.cmd clean install
```

### Wrapper Files
- `mvnw` - Unix shell script
- `mvnw.cmd` - Windows batch file
- `.mvn/wrapper/` - Wrapper configuration

---

## pom.xml Deep Dive

### Project Coordinates

```xml
<groupId>com.javalearner</groupId>
<artifactId>my-project</artifactId>
<version>1.0.0-SNAPSHOT</version>
<packaging>jar</packaging>
```

- **groupId**: Reverse domain (e.g., com.company)
- **artifactId**: Project name
- **version**: Version number (use -SNAPSHOT for development)
- **packaging**: jar, war, pom

### Properties

```xml
<properties>
    <java.version>21</java.version>
    <maven.compiler.source>21</maven.compiler.source>
    <maven.compiler.target>21</maven.compiler.target>
    <project.build.sourceEncoding>UTF-8</project.build.sourceEncoding>
</properties>
```

### Dependencies

```xml
<dependencies>
    <dependency>
        <groupId>org.springframework.boot</groupId>
        <artifactId>spring-boot-starter-web</artifactId>
        <version>3.2.0</version>
    </dependency>

    <!-- Test dependency -->
    <dependency>
        <groupId>org.junit.jupiter</groupId>
        <artifactId>junit-jupiter</artifactId>
        <scope>test</scope>
    </dependency>
</dependencies>
```

### Dependency Scopes

- **compile** (default): Available everywhere
- **test**: Only for tests
- **provided**: Provided by runtime (e.g., servlet API)
- **runtime**: Not needed for compilation, only runtime

### Parent POM (Spring Boot)

```xml
<parent>
    <groupId>org.springframework.boot</groupId>
    <artifactId>spring-boot-starter-parent</artifactId>
    <version>3.2.0</version>
</parent>
```

Inherits:
- Dependency versions (no need to specify versions)
- Plugin configurations
- Default settings

---

## Multi-Module Projects

For Phase 4 (Wallet Backend), you'll create a multi-module project:

### Parent pom.xml

```xml
<project>
    <groupId>com.javalearner</groupId>
    <artifactId>wallet-backend</artifactId>
    <version>1.0.0-SNAPSHOT</version>
    <packaging>pom</packaging>

    <modules>
        <module>common</module>
        <module>domain</module>
        <module>persistence</module>
        <module>service</module>
        <module>chain</module>
        <module>api</module>
    </modules>
</project>
```

### Module Structure

```
wallet-backend/
├── pom.xml                    # Parent POM
├── common/
│   └── pom.xml
├── domain/
│   └── pom.xml
├── service/
│   └── pom.xml
└── api/
    └── pom.xml
```

### Module Dependencies

In `service/pom.xml`:

```xml
<dependencies>
    <dependency>
        <groupId>com.javalearner</groupId>
        <artifactId>domain</artifactId>
        <version>${project.version}</version>
    </dependency>
</dependencies>
```

---

## Common Plugins

### Compiler Plugin

```xml
<plugin>
    <groupId>org.apache.maven.plugins</groupId>
    <artifactId>maven-compiler-plugin</artifactId>
    <version>3.11.0</version>
    <configuration>
        <source>21</source>
        <target>21</target>
    </configuration>
</plugin>
```

### Surefire (Tests)

```xml
<plugin>
    <groupId>org.apache.maven.plugins</groupId>
    <artifactId>maven-surefire-plugin</artifactId>
    <version>3.2.2</version>
</plugin>
```

### Spring Boot Plugin

```xml
<plugin>
    <groupId>org.springframework.boot</groupId>
    <artifactId>spring-boot-maven-plugin</artifactId>
</plugin>
```

### Flyway (Database Migrations)

```xml
<plugin>
    <groupId>org.flywaydb</groupId>
    <artifactId>flyway-maven-plugin</artifactId>
    <version>9.22.3</version>
    <configuration>
        <url>jdbc:postgresql://localhost:5432/wallet_dev</url>
        <user>devuser</user>
        <password>devpass</password>
    </configuration>
</plugin>
```

Run with:
```bash
./mvnw flyway:migrate
```

---

## Profiles

Profiles allow different configurations for different environments.

### In pom.xml

```xml
<profiles>
    <profile>
        <id>dev</id>
        <activation>
            <activeByDefault>true</activeByDefault>
        </activation>
        <properties>
            <spring.profiles.active>dev</spring.profiles.active>
        </properties>
    </profile>

    <profile>
        <id>prod</id>
        <properties>
            <spring.profiles.active>prod</spring.profiles.active>
        </properties>
    </profile>
</profiles>
```

### Activate Profile

```bash
./mvnw clean install -Pprod
```

---

## Dependency Version Management

### Spring Boot Managed Dependencies

With Spring Boot parent, many dependencies don't need versions:

```xml
<dependencies>
    <!-- No version needed! -->
    <dependency>
        <groupId>org.springframework.boot</groupId>
        <artifactId>spring-boot-starter-web</artifactId>
    </dependency>
</dependencies>
```

### Custom Dependency Management

```xml
<dependencyManagement>
    <dependencies>
        <dependency>
            <groupId>org.web3j</groupId>
            <artifactId>core</artifactId>
            <version>4.10.3</version>
        </dependency>
    </dependencies>
</dependencyManagement>
```

Now in child modules:

```xml
<dependencies>
    <dependency>
        <groupId>org.web3j</groupId>
        <artifactId>core</artifactId>
        <!-- Version inherited from parent -->
    </dependency>
</dependencies>
```

---

## Local Repository

Maven stores downloaded dependencies in:
```
~/.m2/repository/
```

### Clear Local Repository

```bash
# Remove all cached dependencies
rm -rf ~/.m2/repository

# Or just for your project
./mvnw dependency:purge-local-repository
```

---

## IDE Integration

### IntelliJ IDEA

1. **Import Maven Project**
   - File → Open → Select `pom.xml`
   - IntelliJ auto-detects Maven project

2. **Maven Tool Window**
   - View → Tool Windows → Maven
   - Shows all goals and lifecycle phases

3. **Reload Maven Project**
   - After changing `pom.xml`, click "Reload" in Maven tool window

4. **Run Maven Goals**
   - Double-click goal in Maven tool window
   - Or: Run → Edit Configurations → Add Maven

### VS Code

Install extension:
- "Maven for Java" by Microsoft

---

## Common Issues & Solutions

### Issue: Dependencies not downloading

```bash
# Try updating
./mvnw clean install -U

# Clear cache and retry
rm -rf ~/.m2/repository
./mvnw clean install
```

### Issue: "Source option 5 is no longer supported"

Update compiler plugin:
```xml
<maven.compiler.source>21</maven.compiler.source>
<maven.compiler.target>21</maven.compiler.target>
```

### Issue: Tests failing

```bash
# Skip tests temporarily
./mvnw clean install -DskipTests

# Run specific test
./mvnw test -Dtest=MyTest#testMethod
```

### Issue: Slow builds

```bash
# Use offline mode (faster if dependencies cached)
./mvnw clean install -o

# Run in parallel
./mvnw clean install -T 4
```

---

## Maven vs Gradle

| Feature | Maven | Gradle |
|---------|-------|--------|
| Configuration | XML (pom.xml) | Groovy/Kotlin DSL |
| Build Speed | Slower | Faster (incremental builds) |
| Learning Curve | Easier | Steeper |
| Enterprise Use | Very common | Growing |
| Android | No | Yes |
| Flexibility | Convention-focused | More flexible |

**For this project**: Maven is chosen because it's the industry standard and easier to learn.

---

## Resources

### Official Documentation
- [Maven Documentation](https://maven.apache.org/guides/)
- [Maven Central Repository](https://central.sonatype.com/)
- [Spring Boot Maven Plugin](https://docs.spring.io/spring-boot/docs/current/maven-plugin/reference/html/)

### Useful Links
- [Maven in 5 Minutes](https://maven.apache.org/guides/getting-started/maven-in-five-minutes.html)
- [POM Reference](https://maven.apache.org/pom.html)
- [Maven Repository Search](https://mvnrepository.com/)

---

## Quick Reference Card

```bash
# Build
./mvnw clean install              # Full clean build
./mvnw clean package              # Build JAR/WAR
./mvnw compile                    # Compile only

# Run
./mvnw spring-boot:run            # Run Spring Boot app
./mvnw exec:java                  # Run main class

# Test
./mvnw test                       # Run all tests
./mvnw test -Dtest=MyTest         # Run specific test
./mvnw clean install -DskipTests  # Skip tests

# Dependencies
./mvnw dependency:tree            # Show dependency tree
./mvnw dependency:analyze         # Find unused dependencies
./mvnw versions:display-dependency-updates  # Check for updates

# Troubleshooting
./mvnw clean install -U           # Force update snapshots
./mvnw clean install -X           # Debug mode
./mvnw clean install -o           # Offline mode
```

---

**Happy Building with Maven!** 🚀
