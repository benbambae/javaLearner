# Day 3: Integer Caching in Java

## Learning Objectives
- Understand how Java caches small Integer objects
- Learn about the difference between `==` and `.equals()` for wrapper types
- Implement a simple caching mechanism

---

## Background: The Integer Cache

In Java, wrapper classes like `Integer` cache frequently-used values for performance optimization. By default, Java caches `Integer` objects in the range **-128 to 127**.

### Example
```java
Integer a = 127;
Integer b = 127;
System.out.println(a == b);  // true (same cached object)

Integer c = 128;
Integer d = 128;
System.out.println(c == d);  // false (different objects)
```

**Why?**
- `==` compares object references (memory addresses)
- Values -128 to 127 are cached, so `a` and `b` point to the same object
- Values outside this range create new objects each time

### Best Practice
Always use `.equals()` for value comparison:
```java
Integer c = 128;
Integer d = 128;
System.out.println(c.equals(d));  // true (compares values)
```

---

## Exercise 1: Demonstrate Integer Caching

Create a Java program that demonstrates the Integer cache behavior.

### Requirements
1. Test integers within cache range (-128 to 127)
2. Test integers outside cache range
3. Print whether `==` returns true or false
4. Explain the results in comments

### Expected Output
```
Testing Integer Cache:
100 == 100: true (cached)
200 == 200: false (not cached)
-128 == -128: true (cached)
128 == 128: false (not cached)
```

### Solution Template
```java
public class IntegerCacheDemo {
    public static void main(String[] args) {
        System.out.println("Testing Integer Cache:");

        // TODO: Test values within cache range
        Integer a1 = 100;
        Integer a2 = 100;
        System.out.println("100 == 100: " + (a1 == a2) + " (cached)");

        // TODO: Test values outside cache range
        Integer b1 = 200;
        Integer b2 = 200;
        System.out.println("200 == 200: " + (b1 == b2) + " (not cached)");

        // TODO: Test edge cases (-128 and 127)

        // TODO: Show correct way to compare using .equals()
    }
}
```

---

## Exercise 2: Implement Your Own Cache

Implement a simple generic cache that stores recently accessed values.

### Requirements
1. Store up to N most recently accessed values
2. Use a `HashMap` for fast lookups
3. When capacity is exceeded, remove the oldest entry
4. Generic: works with any type `K` (key) and `V` (value)

### Starter Code
```java
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.Map;

public class SimpleCache<K, V> {
    private final int capacity;
    private final Map<K, V> cache;

    public SimpleCache(int capacity) {
        this.capacity = capacity;
        // TODO: Initialize cache
        // Hint: LinkedHashMap maintains insertion order
        this.cache = new LinkedHashMap<>(capacity, 0.75f, false) {
            @Override
            protected boolean removeEldestEntry(Map.Entry<K, V> eldest) {
                // TODO: Remove oldest entry when size exceeds capacity
                return false;
            }
        };
    }

    public V get(K key) {
        // TODO: Retrieve value from cache
        return null;
    }

    public void put(K key, V value) {
        // TODO: Add value to cache
    }

    public int size() {
        return cache.size();
    }

    public void clear() {
        cache.clear();
    }
}
```

### Test Cases
```java
import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.*;

class SimpleCacheTest {
    @Test
    void shouldStoreAndRetrieveValues() {
        SimpleCache<String, Integer> cache = new SimpleCache<>(3);

        cache.put("one", 1);
        cache.put("two", 2);

        assertEquals(1, cache.get("one"));
        assertEquals(2, cache.get("two"));
    }

    @Test
    void shouldEvictOldestEntryWhenCapacityExceeded() {
        SimpleCache<String, Integer> cache = new SimpleCache<>(2);

        cache.put("one", 1);
        cache.put("two", 2);
        cache.put("three", 3);  // Should evict "one"

        assertNull(cache.get("one"));  // Evicted
        assertEquals(2, cache.get("two"));
        assertEquals(3, cache.get("three"));
    }

    @Test
    void shouldReturnNullForMissingKey() {
        SimpleCache<String, Integer> cache = new SimpleCache<>(2);

        assertNull(cache.get("nonexistent"));
    }
}
```

---

## Exercise 3: Bonus Challenge

Implement an **LRU (Least Recently Used) Cache**.

### Difference from Simple Cache
- Simple cache evicts **oldest inserted** entry
- LRU cache evicts **least recently accessed** entry

### Example
```java
LRUCache<String, Integer> cache = new LRUCache<>(2);

cache.put("a", 1);
cache.put("b", 2);
cache.get("a");      // Access "a" (now most recently used)
cache.put("c", 3);   // Evicts "b" (least recently used)

cache.get("b");      // null (evicted)
cache.get("a");      // 1 (still present)
cache.get("c");      // 3 (still present)
```

### Hint
Use `LinkedHashMap` with `accessOrder = true`:
```java
new LinkedHashMap<>(capacity, 0.75f, true)
```

---

## Concepts to Master

### 1. Autoboxing and Unboxing
```java
int primitive = 5;
Integer wrapper = primitive;     // Autoboxing (int → Integer)
int back = wrapper;              // Unboxing (Integer → int)
```

### 2. Reference vs Value Comparison
```java
Integer a = 100;
Integer b = 100;
a == b;          // true (cached, same reference)
a.equals(b);     // true (same value)

Integer c = 200;
Integer d = 200;
c == d;          // false (different references)
c.equals(d);     // true (same value)
```

### 3. HashMap vs LinkedHashMap
- **HashMap**: No order guarantees
- **LinkedHashMap**: Maintains insertion order (or access order)

---

## Stretch Goals

If you finish early, try these:

1. **Benchmark**: Compare performance of caching vs non-caching lookups
2. **Thread-safe cache**: Make your cache thread-safe using `synchronized` or `ConcurrentHashMap`
3. **TTL (Time to Live)**: Expire entries after N seconds
4. **Metrics**: Track cache hits/misses

---

## Submission Checklist

- [ ] `IntegerCacheDemo.java` demonstrates caching behavior
- [ ] `SimpleCache.java` implementation passes all tests
- [ ] `SimpleCacheTest.java` has 3+ test cases
- [ ] (Bonus) `LRUCache.java` implemented
- [ ] Code is well-commented
- [ ] Committed with message: `feat(day03): implement integer cache exercises`

---

## Resources

### Java Docs
- [Integer (Java 21)](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/lang/Integer.html)
- [LinkedHashMap (Java 21)](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/util/LinkedHashMap.html)

### Articles
- [Java Integer Cache](https://www.baeldung.com/java-integer-cache)
- [LinkedHashMap Guide](https://www.baeldung.com/java-linked-hashmap)

---

## Reflection Questions

After completing the exercises, answer these:

1. Why does Java cache Integer values from -128 to 127?
2. When should you use `==` vs `.equals()` for Integers?
3. What are the trade-offs of caching? (Memory vs Speed)
4. How would you implement a cache with expiration (TTL)?

Write your answers in a `REFLECTION.md` file.

---

**Estimated Time**: 2-3 hours

**Next**: Day 4 - Generics (Bounded Types, Wildcards)
