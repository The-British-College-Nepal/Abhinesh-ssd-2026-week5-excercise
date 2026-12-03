#!/usr/bin/env bash
# Automated Evaluation & Step Advancement Script for SSD Week 5 Lab
# Evaluates Unit Tests and advances README.md upon successful merge to main

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"
STEP_FILE="$REPO_ROOT/.github/current_step.txt"
STEPS_DIR="$REPO_ROOT/.github/steps"
README_FILE="$REPO_ROOT/README.md"

cd "$REPO_ROOT"

# Determine current step (defaults to 1)
CURRENT_STEP=1
if [ -f "$STEP_FILE" ]; then
  CURRENT_STEP=$(cat "$STEP_FILE" | tr -d '[:space:]')
fi

echo "============================================================"
echo "🤖 SSD Interactive Lab Evaluator — Week 5 (Unit Testing)"
echo "   Current Step: $CURRENT_STEP"
echo "============================================================"

ADVANCED=false

if [ "$CURRENT_STEP" = "1" ]; then
  echo "🔍 Evaluating Step 1: Triangle Classification & Construction Tests..."
  if mvn -B test -Dtest=Step1TriangleClassificationTest; then
    echo "✅ Step 1 tests passed!"
    echo "2" > "$STEP_FILE"
    cp "$STEPS_DIR/step-2.md" "$README_FILE"
    ADVANCED=true
    NEXT_STEP="Step 2: Parameterized Tests & Bug Hunting"

    if [ -n "$GITHUB_STEP_SUMMARY" ]; then
      echo "## 🎉 Step 1 Passed!" >> "$GITHUB_STEP_SUMMARY"
      echo "Excellent job building baseline constructor and classification tests! Your repository has been updated with instructions for **Step 2: Parameterized Tests & Bug Hunting**." >> "$GITHUB_STEP_SUMMARY"
      echo "👉 Run \`git pull origin main\` locally to get the updated README in your IDE!" >> "$GITHUB_STEP_SUMMARY"
    fi
  else
    echo "❌ Step 1 tests failed."
    if [ -n "$GITHUB_STEP_SUMMARY" ]; then
      echo "## ❌ Step 1 Tests Failed" >> "$GITHUB_STEP_SUMMARY"
      echo "Check your test cases in \`src/test/java/testing/Step1TriangleClassificationTest.java\`:" >> "$GITHUB_STEP_SUMMARY"
      echo "* Verify default constructor (1, 1, 1 -> equilateral)." >> "$GITHUB_STEP_SUMMARY"
      echo "* Verify single-argument constructor sets all sides equally." >> "$GITHUB_STEP_SUMMARY"
      echo "* Verify three-argument constructor classifies equilateral, isosceles, and scalene." >> "$GITHUB_STEP_SUMMARY"
      echo "* Verify \`copy()\` creates an independent clone." >> "$GITHUB_STEP_SUMMARY"
    fi
    exit 1
  fi

elif [ "$CURRENT_STEP" = "2" ]; then
  echo "🔍 Evaluating Step 2: Parameterized Calculation Tests & Bug Fixes..."
  if mvn -B test -Dtest=Step1TriangleClassificationTest,Step2ParameterizedCalculationsTest; then
    echo "✅ Step 2 tests passed!"
    echo "3" > "$STEP_FILE"
    cp "$STEPS_DIR/step-3.md" "$README_FILE"
    ADVANCED=true
    NEXT_STEP="Step 3: Edge Cases, Negative Bounds & Code Coverage"

    if [ -n "$GITHUB_STEP_SUMMARY" ]; then
      echo "## 🎉 Step 2 Passed!" >> "$GITHUB_STEP_SUMMARY"
      echo "Great work discovering and fixing the perimeter and average calculation bugs! Your repository has been updated with instructions for **Step 3: Edge Cases, Negative Bounds & Code Coverage**." >> "$GITHUB_STEP_SUMMARY"
      echo "👉 Run \`git pull origin main\` locally to get the updated README in your IDE!" >> "$GITHUB_STEP_SUMMARY"
    fi
  else
    echo "❌ Step 2 tests failed."
    if [ -n "$GITHUB_STEP_SUMMARY" ]; then
      echo "## ❌ Step 2 Tests Failed" >> "$GITHUB_STEP_SUMMARY"
      echo "Bugs were identified in \`src/main/java/testing/Triangle.java\`:" >> "$GITHUB_STEP_SUMMARY"
      echo "* In \`getPerimeter()\`, check that you are adding \`sideA + sideB + sideC\` (the legacy code had \`sideB + sideB\`)." >> "$GITHUB_STEP_SUMMARY"
      echo "* In \`getAverageLength()\`, check operator precedence! It must be \`(sideA + sideB + sideC) / 3\`." >> "$GITHUB_STEP_SUMMARY"
    fi
    exit 1
  fi

elif [ "$CURRENT_STEP" = "3" ]; then
  echo "🔍 Evaluating Step 3: Edge Cases, Negative Bounds & Full Test Suite..."
  if mvn -B test; then
    echo "✅ Step 3 tests passed! Exercise fully completed!"
    echo "completed" > "$STEP_FILE"
    cp "$STEPS_DIR/completed.md" "$README_FILE"
    ADVANCED=true
    NEXT_STEP="Exercise Completed"

    if [ -n "$GITHUB_STEP_SUMMARY" ]; then
      echo "## 🏆 100% Complete! All Tests Passed!" >> "$GITHUB_STEP_SUMMARY"
      echo "You have successfully completed Week 5: Unit Testing & JUnit 5 Suite Design! Your README has been updated to the completion badge." >> "$GITHUB_STEP_SUMMARY"
    fi
  else
    echo "❌ Step 3 tests failed."
    if [ -n "$GITHUB_STEP_SUMMARY" ]; then
      echo "## ❌ Step 3 Tests Failed" >> "$GITHUB_STEP_SUMMARY"
      echo "Check your edge case tests in \`Step3EdgeCasesAndCoverageTest.java\`." >> "$GITHUB_STEP_SUMMARY"
    fi
    exit 1
  fi

else
  echo "🎉 Lab was already completed. Verifying all tests remain green..."
  mvn -B test
  if [ -n "$GITHUB_STEP_SUMMARY" ]; then
    echo "## ✅ All Tests Passing (Lab Complete)" >> "$GITHUB_STEP_SUMMARY"
  fi
fi

# If the step advanced, commit and push changes back to the student repo
if [ "$ADVANCED" = "true" ]; then
  echo "🚀 Committing updated README and advancing step to: $NEXT_STEP"
  git config user.name "github-actions[bot]"
  git config user.email "github-actions[bot]@users.noreply.github.com"
  git add "$README_FILE" "$STEP_FILE"
  git commit -m "🤖 [GitHub Skills] Advance to $NEXT_STEP [skip ci]"
  git push origin main
  echo "✅ Step successfully unlocked!"
fi
