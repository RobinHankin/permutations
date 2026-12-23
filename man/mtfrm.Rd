\name{mtfrm}
\alias{mtfrm.permutation}
\title{Match form for permutation objects}
\description{
  Transform permutation objects (in word or cycle form) to a canonical
  character representation for matching via \code{match()} and
  \code{\%in\%}.
}
\usage{
\method{mtfrm}{permutation}(x)
}
\arguments{
  \item{x}{Object of class \code{permutation}}
}
\value{
  A character vector of canonical cycle strings of the same length as
  \code{x}.
}
\details{
  Coerces \code{x} to cycle form and formats each element using integer
  cycle notation, independent of print options such as \code{perm_set}
  and \code{print_in_length_order}.  This ensures that \code{match()}
  and \code{\%in\%} work consistently across \code{word} and
  \code{cycle} objects and agree with \code{==}.
}
\author{Robin K. S. Hankin}
\seealso{\code{\link[base]{mtfrm}}, \code{\link{Ops.permutation}}}
\examples{
permprod(dodecahedron_face) \%in\% dodecahedron_face
}
\keyword{symbolmath}
