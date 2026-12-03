package testing;

import static org.junit.jupiter.api.Assertions.*;

import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.CsvSource;

/**
 * Step 3: Edge Cases, Negative Bounds & Mutation Verification.
 * 
 * Verifies that:
 * 1. setSides handles negative inputs safely with Math.abs.
 * 2. setSides(int length, int other) correctly updates sides.
 * 3. Triangle calculation bugs have been fully fixed.
 * 
 * @author mdixon (adapted by Sudan Pudasaini)
 */
@DisplayName("Step 3: Edge Cases, Negative Values & Full Suite Verification")
public class Step3EdgeCasesAndCoverageTest {

    @ParameterizedTest
    @CsvSource({
        "-10, 10, 10",
        "10, -10, 10",
        "10, 10, -10",
        "-20, -20, -20"
    })
    @DisplayName("Negative side lengths are converted to absolute positive values")
    void testNegativeSideInputs(int a, int b, int c) {
        Triangle tri = new Triangle(a, b, c);
        assertTrue(tri.getSideA() > 0, "Side A must be strictly positive");
        assertTrue(tri.getSideB() > 0, "Side B must be strictly positive");
        assertTrue(tri.getSideC() > 0, "Side C must be strictly positive");
    }

    @Test
    @DisplayName("setSides(length, other) sets sideA and sideB to length, and sideC to other")
    void testSetTwoSides() {
        Triangle tri = new Triangle();
        tri.setSides(20, 30);

        assertEquals(20, tri.getSideA());
        assertEquals(20, tri.getSideB());
        assertEquals(30, tri.getSideC());
        assertTrue(tri.isIsosceles());
        assertFalse(tri.isEquilateral());
        assertFalse(tri.isScalene());
    }

    @Test
    @DisplayName("setSides(length) sets all three sides to the given absolute length")
    void testSetOneSide() {
        Triangle tri = new Triangle();
        tri.setSides(-15);

        assertEquals(15, tri.getSideA());
        assertEquals(15, tri.getSideB());
        assertEquals(15, tri.getSideC());
        assertTrue(tri.isEquilateral());
    }
}
