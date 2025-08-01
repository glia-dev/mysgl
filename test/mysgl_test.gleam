import gleeunit
import mysgl

pub fn main() -> Nil {
  gleeunit.main()
}

pub fn query_test() {
  mysgl.query("SELECT 1", [], todo)
}
