# Daily Katas

This directory contains your daily coding exercises. Complete 3 small exercises per day to build muscle memory and reinforce concepts.

---

## What are Katas?

A "kata" is a small, focused programming exercise designed to practice specific skills through repetition. Think of it like practicing scales on a musical instrument.

---

## Daily Kata Guidelines

### Rules
1. **Time-boxed**: Spend 30-45 minutes per day
2. **Focus**: One concept at a time
3. **TDD**: Write tests first, then implementation
4. **Refactor**: Make it work, then make it clean
5. **Reflect**: Write a brief note on what you learned

### Structure
Each day's folder should contain:
```
dayXX/
├── README.md          # Problem description
├── Solution.java      # Your implementation
└── SolutionTest.java  # Your tests
```

---

## Example Katas by Phase

### Phase 1: Core Java (Days 3-23)

#### Collections
- Implement a Stack using an array
- Implement a Queue using two stacks
- Find duplicates in an array using HashSet
- Sort a Map by values
- Implement a custom Iterator

#### Generics
- Generic Pair class with type-safe operations
- Generic Box that can only hold Numbers
- Generic method to swap array elements
- Wildcard practice: PECS (Producer Extends, Consumer Super)

#### Streams
- Parse CSV and group by column
- Find top N elements from a stream
- Flatten nested lists
- Custom Collector implementation

#### Concurrency
- Producer-Consumer with BlockingQueue
- Thread-safe Singleton (double-checked locking)
- Parallel sum using ExecutorService
- CompletableFuture chain with error handling

### Phase 2: Performance (Days 24-30)

- Benchmark ArrayList vs LinkedList operations
- Memory-efficient String operations
- Object pooling implementation
- Lazy initialization pattern

### Phase 3: Spring Boot (Days 31-51)

- REST endpoint with validation
- Custom Spring annotation
- JPA query with dynamic criteria
- Custom cache key generator

### Phase 4: Wallet Backend (Days 52-90)

- Ethereum address validation
- BIP-39 mnemonic generation
- Gas price calculation
- Transaction serialization

---

## Kata Resources

### Online Platforms
- [Exercism](https://exercism.org/tracks/java) - Mentored exercises
- [Codewars](https://www.codewars.com/) - Community challenges
- [LeetCode](https://leetcode.com/) - Interview prep
- [HackerRank](https://www.hackerrank.com/domains/java) - Skill certification

### Kata Collections
- [Coding Dojo Kata Catalogue](http://codingdojo.org/kata/)
- [Awesome Katas](https://github.com/gamontal/awesome-katas)

---

## Example: Day 1 Kata

### Problem: Two Sum
Given an array of integers and a target sum, return indices of two numbers that add up to the target.

**Example**:
```
Input: nums = [2, 7, 11, 15], target = 9
Output: [0, 1]
Explanation: nums[0] + nums[1] = 2 + 7 = 9
```

### Setup
```bash
mkdir -p day01
cd day01
```

### 1. Write Test First (TDD)
**TwoSumTest.java**:
```java
import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.*;

class TwoSumTest {
    @Test
    void shouldFindTwoNumbersThatSumToTarget() {
        TwoSum solution = new TwoSum();
        int[] nums = {2, 7, 11, 15};
        int target = 9;

        int[] result = solution.twoSum(nums, target);

        assertArrayEquals(new int[]{0, 1}, result);
    }

    @Test
    void shouldHandleNegativeNumbers() {
        TwoSum solution = new TwoSum();
        int[] nums = {-3, 4, 3, 90};
        int target = 0;

        int[] result = solution.twoSum(nums, target);

        assertArrayEquals(new int[]{0, 2}, result);
    }

    @Test
    void shouldThrowWhenNoSolutionExists() {
        TwoSum solution = new TwoSum();
        int[] nums = {1, 2, 3};
        int target = 7;

        assertThrows(IllegalArgumentException.class, () -> {
            solution.twoSum(nums, target);
        });
    }
}
```

### 2. Implement Solution
**TwoSum.java**:
```java
import java.util.HashMap;
import java.util.Map;

public class TwoSum {
    public int[] twoSum(int[] nums, int target) {
        Map<Integer, Integer> numToIndex = new HashMap<>();

        for (int i = 0; i < nums.length; i++) {
            int complement = target - nums[i];

            if (numToIndex.containsKey(complement)) {
                return new int[]{numToIndex.get(complement), i};
            }

            numToIndex.put(nums[i], i);
        }

        throw new IllegalArgumentException("No two sum solution");
    }
}
```

### 3. Verify Tests Pass
```bash
./mvnw test -Dtest=TwoSumTest
```

### 4. Reflect
**README.md**:
```markdown
# Day 01: Two Sum

## Problem
Find two numbers in an array that sum to a target.

## Approach
- Use HashMap to store seen numbers and their indices
- For each number, check if its complement exists in the map
- Time: O(n), Space: O(n)

## What I Learned
- HashMap lookups are O(1) on average
- Trade-off: Space for speed
- Test-Driven Development forces clear thinking before coding

## Variations to Try
- What if array is sorted? (Two pointers: O(n) time, O(1) space)
- What if we need all pairs? (Return List<int[]>)
- What about three sum? (Requires O(n²) time)
```

---

## Kata Schedule (Suggested)

### Week 1: Arrays & Strings
- Day 1: Two Sum
- Day 2: Valid Anagram
- Day 3: Contains Duplicate
- Day 4: Maximum Subarray
- Day 5: Merge Intervals
- Day 6: String Compression
- Day 7: Review & Refactor Week 1 katas

### Week 2: Linked Lists & Stacks
- Day 8: Reverse Linked List
- Day 9: Detect Cycle
- Day 10: Merge Two Sorted Lists
- Day 11: Valid Parentheses
- Day 12: Min Stack
- Day 13: Implement Queue using Stacks
- Day 14: Review & Refactor Week 2 katas

### Week 3: Trees & Recursion
- Day 15: Maximum Depth of Binary Tree
- Day 16: Same Tree
- Day 17: Invert Binary Tree
- Day 18: Binary Tree Level Order Traversal
- Day 19: Fibonacci (Dynamic Programming)
- Day 20: Climbing Stairs
- Day 21: Review & Refactor Week 3 katas

### Week 4-13: Mix of All Topics
Continue with medium-difficulty problems focusing on:
- HashMap optimizations
- Stream API challenges
- Concurrency puzzles
- Design pattern implementations
- Blockchain-specific algorithms

---

## Tracking Your Progress

Update this checklist as you complete katas:

| Day | Kata | Difficulty | Status |
|-----|------|------------|--------|
| 01  | Two Sum | Easy | ⬜ |
| 02  | Valid Anagram | Easy | ⬜ |
| 03  | Contains Duplicate | Easy | ⬜ |
| 04  | Maximum Subarray | Medium | ⬜ |
| 05  | Merge Intervals | Medium | ⬜ |
| 06  | String Compression | Easy | ⬜ |
| 07  | Review Week 1 | - | ⬜ |
| ... | ... | ... | ⬜ |

---

## Tips for Success

### Do
✅ Time yourself (aim for 30 minutes per kata)
✅ Write tests first (TDD)
✅ Optimize after it works (don't prematurely optimize)
✅ Write comments explaining your approach
✅ Review others' solutions after solving

### Don't
❌ Copy solutions without understanding
❌ Skip writing tests
❌ Move on if you don't understand why it works
❌ Spend more than 1 hour stuck (ask for help!)

---

## Kata Retrospective Template

After each week, reflect:

```markdown
## Week X Retrospective

**Katas Completed**: X/7

**Easiest Kata**: [Name]
**Why**: [Reason]

**Hardest Kata**: [Name]
**What made it hard**: [Reason]
**How I solved it**: [Approach]

**Patterns I Noticed**:
- [Pattern 1]
- [Pattern 2]

**Concepts to Review**:
- [Concept 1]
- [Concept 2]

**Next Week's Focus**:
- [Goal 1]
- [Goal 2]
```

---

## Recommended Daily Routine

1. **Morning (15 min)**: Read kata problem, understand requirements
2. **Afternoon (30 min)**: Implement solution with tests
3. **Evening (15 min)**: Refactor, write reflection, commit

```bash
# Daily commit template
git add daily-katas/dayXX
git commit -m "kata(dayXX): solve [Kata Name]

Difficulty: [Easy/Medium/Hard]
Time: [XX minutes]
Approach: [Brief description]
"
```

---

## Final Note

Consistency beats intensity. Solve one kata every day, even if it takes just 15 minutes. After 90 days, you'll have solved 90+ problems and built incredible muscle memory.

**Start small. Stay consistent. Get better every day.**

---

*Last Updated*: 2025-10-22
