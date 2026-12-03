package testing;

import static org.junit.jupiter.api.Assertions.*;

import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.CsvSource;

/**
 * Step 2: Parameterized and Boundary Value Tests.
 * 
 * These tests specifically target calculations:
 * - testPerimeter() with CsvSource triplets
 * - testAverageLength() with CsvSource triplets
 * 
 * These tests will intentionally FAIL against the starter Triangle.java,
 * exposing the two legacy bugs!
 * 
 * @author mdixon (adapted by Sudan Pudasaini)
 */
@DisplayName("Step 2: Parameterized Calculation Tests (Bug Hunting)")
public class Step2ParameterizedCalculationsTest {

    @ParameterizedTest(name = "Perimeter for [{0}, {1}, {2}] should equal {3}")
    @CsvSource({
        "1, 1, 1, 3",
        "1, 2, 3, 6",
        "10, 10, 20, 40",
        "15, 16, 15, 46",
        "3, 2, 1, 6",
        "100, 100, 100, 300",
        "20, 21, 21, 62",
        "1, 1000, 2, 1003"
    })
    @DisplayName("testPerimeter() correctly computes sum of all three sides (A + B + C)")
    void testPerimeter(int a, int b, int c, int expectedPerimeter) {
        Triangle tri = new Triangle(a, b, c);
        assertEquals(expectedPerimeter, tri.getPerimeter(),
                "Perimeter must equal sideA + sideB + sideC for sides [" + a + ", " + b + ", " + c + "]");
    }

    @ParameterizedTest(name = "Average for [{0}, {1}, {2}] should equal {3}")
    @CsvSource({
        "3, 3, 3, 3",
        "10, 20, 30, 20",
        "6, 12, 18, 12",
        "9, 9, 12, 10",
        "15, 15, 15, 15"
    })
    @DisplayName("testAverageLength() correctly computes integer average (A + B + C) / 3")
    void testAverageLength(int a, int b, int c, int expectedAvg) {
        Triangle tri = new Triangle(a, b, c);
        assertEquals(expectedAvg, tri.getAverageLength(),
                "Average must be (sideA + sideB + sideC) / 3 for sides [" + a + ", " + b + ", " + c + "]");
    }
}
