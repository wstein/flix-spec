package flix.spec

import java.nio.file.Paths
import org.junit.runner.RunWith
import org.scalatest.funsuite.AnyFunSuite
import org.scalatest.matchers.should.Matchers
import org.scalatestplus.junit.JUnitRunner

@RunWith(classOf[JUnitRunner])
class NameMathRegressionTest extends AnyFunSuite with Matchers {
  test("the pinned compiler weeds a math-name infix operator") {
    WeedCheck.weed(Paths.get("../../defects/reproducers/math-name-binary-operator.flix")) shouldBe Right(Nil)
  }
}
