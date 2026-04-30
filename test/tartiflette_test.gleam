// IMPORTS ---------------------------------------------------------------------

import filepath
import gleam/list
import gleeunit
import simplifile
import tartiflette

// MAIN ------------------------------------------------------------------------

pub fn main() -> Nil {
  gleeunit.main()
}

// TESTS -----------------------------------------------------------------------

pub fn simple_test() {
  let assert Ok(tarball) = simplifile.read_bits("./test/fixtures/simple.tar")
  let assert Ok(files) = tartiflette.extract(tarball)
  use entry <- list.each(files)

  case entry {
    tartiflette.File(name:, content:) -> {
      let path = filepath.join("./test/fixtures/simple", name)
      let assert Ok(expected) = simplifile.read_bits(path)

      assert content == expected
    }

    _ -> panic
  }
}

pub fn gnu_test() {
  let assert Ok(tarball) = simplifile.read_bits("./test/fixtures/gnu.tar")
  let assert Ok(files) = tartiflette.extract(tarball)
  use entry <- list.each(files)

  case entry {
    tartiflette.File(name:, content:) -> {
      let path = filepath.join("./test/fixtures/gnu", name)
      let assert Ok(expected) = simplifile.read_bits(path)

      assert content == expected
    }

    _ -> panic
  }
}

pub fn folder_test() {
  let assert Ok(tarball) = simplifile.read_bits("./test/fixtures/folder.tar")
  let assert Ok(files) = tartiflette.extract(tarball)
  use entry <- list.each(files)

  case entry {
    tartiflette.File(name:, content:) -> {
      let path = filepath.join("./test/fixtures/folder", name)
      let assert Ok(expected) = simplifile.read_bits(path)

      assert content == expected
    }

    _ -> panic
  }
}
