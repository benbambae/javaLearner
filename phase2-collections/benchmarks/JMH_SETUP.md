# JMH Benchmarking with Maven

Java Microbenchmark Harness (JMH) is a tool for building, running, and analyzing nano/micro/milli/macro benchmarks written in Java.

---

## Setup JMH with Maven

### Step 1: Add JMH Dependencies to pom.xml

Add these dependencies to your `pom.xml`:

```xml
<dependencies>
    <!-- JMH Core -->
    <dependency>
        <groupId>org.openjdk.jmh</groupId>
        <artifactId>jmh-core</artifactId>
        <version>1.37</version>
    </dependency>

    <!-- JMH Annotation Processor -->
    <dependency>
        <groupId>org.openjdk.jmh</groupId>
        <artifactId>jmh-generator-annprocess</artifactId>
        <version>1.37</version>
        <scope>provided</scope>
    </dependency>
</dependencies>
```

### Step 2: Add Maven Shade Plugin

This creates an executable JAR with all dependencies:

```xml
<build>
    <plugins>
        <plugin>
            <groupId>org.apache.maven.plugins</groupId>
            <artifactId>maven-shade-plugin</artifactId>
            <version>3.5.1</version>
            <executions>
                <execution>
                    <phase>package</phase>
                    <goals>
                        <goal>shade</goal>
                    </goals>
                    <configuration>
                        <finalName>benchmarks</finalName>
                        <transformers>
                            <transformer implementation="org.apache.maven.plugins.shade.resource.ManifestResourceTransformer">
                                <mainClass>org.openjdk.jmh.Main</mainClass>
                            </transformer>
                        </transformers>
                    </configuration>
                </execution>
            </executions>
        </plugin>
    </plugins>
</build>
```

---

## Example Benchmark

### ArrayListVsLinkedListBenchmark.java

```java
package com.javalearner.benchmarks;

import org.openjdk.jmh.annotations.*;
import org.openjdk.jmh.infra.Blackhole;

import java.util.ArrayList;
import java.util.LinkedList;
import java.util.List;
import java.util.concurrent.TimeUnit;

@BenchmarkMode(Mode.AverageTime)
@OutputTimeUnit(TimeUnit.NANOSECONDS)
@State(Scope.Thread)
@Warmup(iterations = 3, time = 1, timeUnit = TimeUnit.SECONDS)
@Measurement(iterations = 5, time = 1, timeUnit = TimeUnit.SECONDS)
@Fork(1)
public class ArrayListVsLinkedListBenchmark {

    @Param({"100", "1000", "10000"})
    private int size;

    private List<Integer> arrayList;
    private List<Integer> linkedList;

    @Setup
    public void setup() {
        arrayList = new ArrayList<>();
        linkedList = new LinkedList<>();

        for (int i = 0; i < size; i++) {
            arrayList.add(i);
            linkedList.add(i);
        }
    }

    @Benchmark
    public void arrayListGet(Blackhole bh) {
        for (int i = 0; i < size; i++) {
            bh.consume(arrayList.get(i));
        }
    }

    @Benchmark
    public void linkedListGet(Blackhole bh) {
        for (int i = 0; i < size; i++) {
            bh.consume(linkedList.get(i));
        }
    }

    @Benchmark
    public void arrayListAdd() {
        List<Integer> list = new ArrayList<>();
        for (int i = 0; i < size; i++) {
            list.add(i);
        }
    }

    @Benchmark
    public void linkedListAdd() {
        List<Integer> list = new LinkedList<>();
        for (int i = 0; i < size; i++) {
            list.add(i);
        }
    }

    @Benchmark
    public void arrayListRemove() {
        List<Integer> list = new ArrayList<>(arrayList);
        for (int i = size - 1; i >= 0; i--) {
            list.remove(i);
        }
    }

    @Benchmark
    public void linkedListRemove() {
        List<Integer> list = new LinkedList<>(linkedList);
        for (int i = size - 1; i >= 0; i--) {
            list.remove(i);
        }
    }
}
```

---

## Running Benchmarks

### Method 1: Build and Run JAR

```bash
# Build the benchmark JAR
mvn clean package

# Run all benchmarks
java -jar target/benchmarks.jar

# Run specific benchmark
java -jar target/benchmarks.jar ArrayListVsLinkedListBenchmark

# Run with specific parameters
java -jar target/benchmarks.jar -p size=10000

# Save results to file
java -jar target/benchmarks.jar -rf json -rff results.json
```

### Method 2: Using Exec Maven Plugin

Add this plugin to your `pom.xml`:

```xml
<plugin>
    <groupId>org.codehaus.mojo</groupId>
    <artifactId>exec-maven-plugin</artifactId>
    <version>3.1.1</version>
    <executions>
        <execution>
            <id>run-benchmarks</id>
            <phase>integration-test</phase>
            <goals>
                <goal>exec</goal>
            </goals>
            <configuration>
                <classpathScope>test</classpathScope>
                <executable>java</executable>
                <arguments>
                    <argument>-classpath</argument>
                    <classpath/>
                    <argument>org.openjdk.jmh.Main</argument>
                    <argument>.*</argument>
                </arguments>
            </configuration>
        </execution>
    </executions>
</plugin>
```

Then run:
```bash
mvn clean install
mvn exec:exec@run-benchmarks
```

---

## JMH Annotations Explained

### @BenchmarkMode
Defines what to measure:
- `Mode.Throughput`: Operations per time unit
- `Mode.AverageTime`: Average time per operation
- `Mode.SampleTime`: Sampling time for each operation
- `Mode.SingleShotTime`: Time for single execution

### @OutputTimeUnit
Time unit for results (e.g., `TimeUnit.NANOSECONDS`, `TimeUnit.MILLISECONDS`)

### @State
Defines the scope of state objects:
- `Scope.Thread`: Each thread gets its own instance
- `Scope.Benchmark`: All threads share one instance
- `Scope.Group`: Each thread group shares one instance

### @Warmup
Number of warmup iterations before actual measurement

### @Measurement
Number of measurement iterations

### @Fork
Number of JVM forks (separate processes)

### @Param
Parameterizes benchmarks with different values

### @Setup / @TearDown
Methods to run before/after benchmarks
- `Level.Trial`: Once per fork
- `Level.Iteration`: Once per iteration
- `Level.Invocation`: Once per method invocation

---

## Best Practices

### 1. Use Blackhole to Prevent Dead Code Elimination

```java
@Benchmark
public void goodBenchmark(Blackhole bh) {
    int result = expensiveCalculation();
    bh.consume(result);  // Prevents JVM from optimizing away
}

@Benchmark
public void badBenchmark() {
    int result = expensiveCalculation();  // JVM might optimize this out!
}
```

### 2. Avoid Loop Optimizations

```java
// Bad: JVM might optimize the loop
@Benchmark
public int badLoop() {
    int sum = 0;
    for (int i = 0; i < 1000; i++) {
        sum += i;
    }
    return sum;
}

// Good: Use JMH's built-in loop control
@Benchmark
@OperationsPerInvocation(1000)
public int goodLoop() {
    // JMH handles loop iteration counting
    return expensiveOperation();
}
```

### 3. Sufficient Warmup

```java
@Warmup(iterations = 5, time = 1, timeUnit = TimeUnit.SECONDS)
@Measurement(iterations = 10, time = 1, timeUnit = TimeUnit.SECONDS)
```

### 4. Use @Fork for Isolated Runs

```java
@Fork(value = 3, jvmArgs = {"-Xms2G", "-Xmx2G"})
```

---

## Sample Output

```
Benchmark                                      (size)  Mode  Cnt      Score      Error  Units
ArrayListVsLinkedListBenchmark.arrayListGet      100  avgt    5    147.234 ±    2.345  ns/op
ArrayListVsLinkedListBenchmark.arrayListGet     1000  avgt    5   1543.123 ±   45.234  ns/op
ArrayListVsLinkedListBenchmark.linkedListGet     100  avgt    5   2345.234 ±   67.234  ns/op
ArrayListVsLinkedListBenchmark.linkedListGet    1000  avgt    5  45234.234 ± 1234.234  ns/op
```

**Interpretation**: ArrayList.get() is **~15x faster** than LinkedList.get() due to random access vs sequential traversal.

---

## Visualizing Results

### Generate JSON Results

```bash
java -jar target/benchmarks.jar -rf json -rff results.json
```

### Use JMH Visualizer

Upload to [JMH Visualizer](https://jmh.morethan.io/) or use the command-line tool:

```bash
# Install
npm install -g jmh-visualizer

# Generate HTML report
jmh-visualizer results.json
```

---

## Complete pom.xml Example

```xml
<?xml version="1.0" encoding="UTF-8"?>
<project xmlns="http://maven.apache.org/POM/4.0.0"
         xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
         xsi:schemaLocation="http://maven.apache.org/POM/4.0.0
         http://maven.apache.org/xsd/maven-4.0.0.xsd">
    <modelVersion>4.0.0</modelVersion>

    <groupId>com.javalearner</groupId>
    <artifactId>jmh-benchmarks</artifactId>
    <version>1.0-SNAPSHOT</version>

    <properties>
        <maven.compiler.source>21</maven.compiler.source>
        <maven.compiler.target>21</maven.compiler.target>
        <jmh.version>1.37</jmh.version>
    </properties>

    <dependencies>
        <dependency>
            <groupId>org.openjdk.jmh</groupId>
            <artifactId>jmh-core</artifactId>
            <version>${jmh.version}</version>
        </dependency>
        <dependency>
            <groupId>org.openjdk.jmh</groupId>
            <artifactId>jmh-generator-annprocess</artifactId>
            <version>${jmh.version}</version>
            <scope>provided</scope>
        </dependency>
    </dependencies>

    <build>
        <plugins>
            <plugin>
                <groupId>org.apache.maven.plugins</groupId>
                <artifactId>maven-shade-plugin</artifactId>
                <version>3.5.1</version>
                <executions>
                    <execution>
                        <phase>package</phase>
                        <goals>
                            <goal>shade</goal>
                        </goals>
                        <configuration>
                            <finalName>benchmarks</finalName>
                            <transformers>
                                <transformer implementation="org.apache.maven.plugins.shade.resource.ManifestResourceTransformer">
                                    <mainClass>org.openjdk.jmh.Main</mainClass>
                                </transformer>
                            </transformers>
                        </configuration>
                    </execution>
                </executions>
            </plugin>
        </plugins>
    </build>
</project>
```

---

## Exercise: Day 24

Create benchmarks comparing:

1. **ArrayList vs LinkedList**
   - get() operation
   - add() operation
   - remove() from end
   - remove() from middle

2. **HashMap vs TreeMap**
   - put() operation
   - get() operation
   - containsKey() operation

3. **HashSet vs TreeSet**
   - add() operation
   - contains() operation

**Deliverable**:
- Benchmark code
- Results in JSON format
- Analysis document explaining performance differences

---

## Resources

- [JMH Documentation](https://github.com/openjdk/jmh)
- [JMH Samples](https://github.com/openjdk/jmh/tree/master/jmh-samples/src/main/java/org/openjdk/jmh/samples)
- [Avoiding Benchmarking Pitfalls](https://www.oracle.com/technical-resources/articles/java/architect-benchmarking.html)

---

**Happy Benchmarking!** 🚀
