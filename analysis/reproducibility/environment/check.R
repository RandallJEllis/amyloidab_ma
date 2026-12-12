# Check the effective library, including dependencies already installed globally.
lock <- jsonlite::read_json("renv.lock")
expected <- vapply(lock$Packages, function(x) x$Version, character(1))
found <- vapply(names(expected), function(name) {
  tryCatch(as.character(packageVersion(name)), error = function(e) "missing")
}, character(1))
bad <- names(expected)[as.character(package_version(expected)) != found]
if (length(bad) || as.character(getRversion()) != lock$R$Version) {
  stop("Expected R ", lock$R$Version, " and locked package versions. Mismatched packages: ",
       paste(bad, collapse = ", "), ". Run Rscript environment/restore.R under the pinned R.")
}
message("PASS: R ", getRversion(), " and ", length(expected), " locked dependencies")
