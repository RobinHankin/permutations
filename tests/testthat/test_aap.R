test_that("Test suite aap.R; mtfrm() and %in% (issue #72)", {
  expect_identical(
    permprod(dodecahedron_face) %in% dodecahedron_face,
    TRUE
  )
  expect_identical(
    permprod(dodecahedron_face) %in% dodecahedron_face,
    as.cycle(permprod(dodecahedron_face)) %in% dodecahedron_face
  )
  expect_identical(
    dodecahedron_face %in% permprod(dodecahedron_face),
    dodecahedron_face == permprod(dodecahedron_face)
  )

  w <- as.word(c(2, 1, 3))
  w2 <- as.word(c(2, 1))
  cyc <- as.cycle("(12)")

  expect_true(w %in% cyc)
  expect_true(cyc %in% w)
  expect_true(w %in% w2)
  expect_true(w2 %in% w)
  expect_true(as.word(1) %in% id)
  expect_true(id %in% as.word(1))

  expect_identical(match(allperms(3), as.cycle(c("(12)", "(132)"))), c(NA_integer_, NA_integer_, 1L, NA_integer_, 2L, NA_integer_))
  expect_identical(mtfrm(nullword), character(0))
  expect_identical(mtfrm(nullcycle), character(0))

  old_opts <- options(perm_set = letters, print_in_length_order = TRUE, scipen = 0)
  on.exit(options(old_opts), add = TRUE)
  a <- as.word(c(seq_len(26), 28L, 27L))
  b <- as.word(c(seq_len(27), 29L, 28L))
  expect_false(a %in% b)
  expect_true(a %in% as.cycle(a))

  m <- as.cycle("(1,2)(3,4,5)")
  expect_true(m %in% as.word(m))
  expect_true(as.word(m) %in% m)

  cc <- char2cycle("(1,100000)")
  ci <- cycle(list(list(c(1L, 100000L))))
  expect_true(cc == ci)
  expect_true(cc %in% ci)
  expect_true(ci %in% cc)

  options(scipen = -5)
  c100 <- as.cycle(c(1, 100))
  w100 <- as.word(c(100L, 2:99, 1L))
  expect_true(c100 == w100)
  expect_true(c100 %in% w100)
  expect_true(w100 %in% c100)

  cf <- cycle(list(list(c(1.01, 2.0))))
  expect_true(cf == as.cycle("(12)"))
  expect_true(cf %in% as.cycle("(12)"))
  expect_true(as.cycle("(12)") %in% cf)
})
