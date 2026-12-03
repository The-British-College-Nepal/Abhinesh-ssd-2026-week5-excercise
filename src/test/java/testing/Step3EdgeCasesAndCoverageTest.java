package testing;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

import org.junit.jupiter.api.Test;

/**
 * Boundary value and edge case tests for Triangle.
 *
 * @author Abhinesh
 */
class Step3EdgeCasesAndCoverageTest {

    @Test
    void negativeValueInConstructorIsNormalized() {
        Triangle t = new Triangle(-10, 10, 10);
        assertEquals(10, t.getSideA());
        assertEquals(10, t.getSideB());
        assertEquals(10, t.getSideC());
        assertTrue(t.isEquilateral());
    }

    @Test
    void negativeSingleSideConstructorIsNormalized() {
        Triangle t = new Triangle(-7);
        assertEquals(7, t.getSideA());
        assertEquals(7, t.getSideB());
        assertEquals(7, t.getSideC());
        assertTrue(t.isEquilateral());
    }

    @Test
    void negativeValuesInSetSidesAreNormalized() {
        Triangle t = new Triangle();
        t.setSides(-10, 10, -10);
        assertEquals(10, t.getSideA());
        assertEquals(10, t.getSideB());
        assertEquals(10, t.getSideC());
        assertTrue(t.isEquilateral());
    }

    @Test
    void setSidesWithTwoArgumentsMakesIsosceles() {
        Triangle t = new Triangle();
        t.setSides(20, 30);
        assertEquals(20, t.getSideA());
        assertEquals(20, t.getSideB());
        assertEquals(30, t.getSideC());
        assertTrue(t.isIsosceles());
        assertFalse(t.isEquilateral());
        assertFalse(t.isScalene());
    }

    @Test
    void setSidesWithOneNegativeArgumentMakesEquilateral() {
        Triangle t = new Triangle(1, 2, 3);
        t.setSides(-15);
        assertEquals(15, t.getSideA());
        assertEquals(15, t.getSideB());
        assertEquals(15, t.getSideC());
        assertTrue(t.isEquilateral());
    }

    @Test
    void copyIsIndependentOfOriginal() {
        Triangle original = new Triangle(3, 4, 5);
        Triangle copy = original.copy();
        copy.setSides(9);
        assertEquals(3, original.getSideA());
        assertEquals(4, original.getSideB());
        assertEquals(5, original.getSideC());
        assertTrue(copy.isEquilateral());
    }
}