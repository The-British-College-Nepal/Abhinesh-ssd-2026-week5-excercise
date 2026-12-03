# 🧪 SSD Interactive Lab: Unit Testing, TDD & JUnit 5 Test Suite Design
**Software Systems Development (CRN 12391) · Level 5**  
**The British College (Leeds Beckett University) · Sudan Pudasaini**

```
Progress: [██████░░░░░░░░░░░░] Step 1 of 3 (In Progress)
```

---

> [!IMPORTANT]
> ### 🏷️ Repository Creation & Naming Convention
> Before writing any code, you must create your own copy of this lab repository:
> 1. Click the green **"Use this template"** ➡️ **"Create a new repository"** button at the top right of this page (or click **Fork**).
> 2. **Owner:** Select **`The-British-College-Nepal`** (or your own GitHub account).
> 3. **Repository Name:** You **MUST** strictly follow this exact naming format:
>    ```text
>    <your-name>-ssd-2026-week5-exercise
>    ```
>    * ✅ **Correct Examples:**
>      * `sudan-ssd-2026-week5-exercise`
>      * `crystal-ssd-2026-week5-exercise`
>      * `garima-ssd-2026-week5-exercise`
>      * `sujal-ssd-2026-week5-exercise`
>      * `roshan-ssd-2026-week5-exercise`
>    * ❌ **Incorrect Examples:** `week5`, `lab5`, `TestingLab`, `my-tests`.
> 4. **Visibility:** Select **Public**.
> 5. Click **"Create repository"**.
> 6. Clone your newly created repository to your laptop/lab machine:
>    ```bash
>    git clone https://github.com/The-British-College-Nepal/<your-name>-ssd-2026-week5-exercise.git
>    cd <your-name>-ssd-2026-week5-exercise
>    ```

---

## 🎯 Welcome to Your Week 5 Interactive Lab!

Welcome! In professional software systems, "it runs on my machine" is never acceptable. High-reliability systems depend on **automated unit testing, regression prevention, boundary analysis, and Test-Driven Development (TDD)**.

In this interactive lab, you will work on the classic **Triangle Testing Problem** from the Leeds Beckett University curriculum:
1. **Explore the System Under Test:** You are given [`Triangle.java`](src/main/java/testing/Triangle.java), which handles equilateral, isosceles, and scalene geometries.
2. **Design an Automated Test Suite:** Use modern **JUnit 5** annotations (`@Test`, `@DisplayName`, `@ParameterizedTest`, `@CsvSource`).
3. **Hunt Down Legacy Bugs:** Discover and fix planted arithmetic and precedence bugs using automated assertions.

Just like GitHub Skills:
1. Work in an isolated feature branch.
2. Verify tests locally via Maven (`mvn test`).
3. Merge into `main` and push to GitHub.
4. GitHub Actions evaluates your suite and **automatically unlocks Step 2!**

---

## 🌿 The Git Branching Rule for Week 5

> [!IMPORTANT]
> ### 📢 In-Lab Policy: Work in a Feature Branch!
> Never commit directly to `main`. Create an isolated feature branch for Step 1, verify your tests locally, and merge into `main` only when ready.

Open your terminal inside your cloned repository and switch to a new branch (or run `./start_exercise.sh`):

```bash
# 1. Ensure your local main is up to date
git checkout main
git pull origin main

# 2. Create and switch to your Step 1 feature branch
git checkout -b feature/step1-triangle-tests

# 3. Confirm you are on your new branch (look for the * asterisk)
git branch
```

---

## 📝 Step 1: Triangle Construction & Classification Testing

Open [`src/test/java/testing/Step1TriangleClassificationTest.java`](src/test/java/testing/Step1TriangleClassificationTest.java) and [`src/main/java/testing/Triangle.java`](src/main/java/testing/Triangle.java).

### Your Step 1 Tasks:
1. **Inspect `Triangle.java`:**
   * Understand the geometric rules:
     * **Equilateral:** all 3 sides equal (`sideA == sideB && sideA == sideC`).
     * **Isosceles:** exactly 2 sides equal.
     * **Scalene:** all 3 sides distinct.
2. **Review and Complete `Step1TriangleClassificationTest.java`:**
   * Test the default constructor: verify it initializes sides to `1, 1, 1` (equilateral).
   * Test single-argument constructor: verify `new Triangle(10)` creates equilateral sides `10, 10, 10`.
   * Test three-argument constructor: verify proper classification of equilateral, isosceles, and scalene.
   * Test path permutations: ensure `isScalene()` returns true regardless of side order (`[1, 2, 3]`, `[3, 2, 1]`, `[2, 3, 1]`).
   * Test deep cloning: ensure modifying a `copy()` does not alter the original triangle.
3. **Run tests locally:**
   ```bash
   mvn test -Dtest=Step1TriangleClassificationTest
   ```
4. **Commit, Merge & Push:**
   ```bash
   git add src/test/java/testing/Step1TriangleClassificationTest.java
   git commit -m "test: implement baseline Triangle classification and construction tests"
   git checkout main
   git merge feature/step1-triangle-tests
   git push origin main
   ```
5. Check GitHub Actions! Pull `main` when tests pass to reveal **Step 2**.
   ```bash
   git pull origin main
   ```
