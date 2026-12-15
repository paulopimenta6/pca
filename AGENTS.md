# Repository Guidelines

## Project Structure & Module Organization

This RStudio project explores dimensionality reduction and principal component analysis (PCA). Open `pca.Rproj` to work from the project root.

- `src/pca_01.R` defines measurements for six robots, plots them in one to three dimensions, and centers two variables.
- `src/pca_02.R` runs `prcomp()` on R’s built-in `USArrests` dataset and plots variable contributions.
- Edit `src/pca.Rmd` for notebook changes. RStudio generates `src/pca.nb.html` from it.

The examples use inline or built-in data. There is no separate assets directory.

## Build, Test, and Development Commands

No build step is required. Run these commands from the project root.

- `Rscript -e 'install.packages(c("scatterplot3d", "factoextra", "rmarkdown"), repos = "https://cloud.r-project.org")'` installs the plotting and notebook dependencies.
- `Rscript --vanilla src/pca_01.R` runs the robot examples in a clean session.
- `Rscript --vanilla src/pca_02.R` generates the PCA plots.

Inspect `Rplots.pdf` after each command-line run. The next run may overwrite it.

## Coding Style & Naming Conventions

Use UTF-8 and two-space indentation as configured in `pca.Rproj`. Prefer `<-` for assignment, align multiline arguments, and continue the numbered script pattern, such as `pca_03.R`. Keep explanatory comments in Portuguese to match the examples. No formatter or linter is configured.

## Testing Guidelines

There is no automated test suite, test naming convention, or coverage threshold. Run each changed script and inspect its plots. Check that `colMeans(DF_Robots_tc)` is close to zero and that `nrow(meuPCA$x)` equals 50.

For a clean notebook session, run `DF_robos <- as.data.frame(matrix(NA_real_, 3, 6))` in the RStudio console before executing the chunks in order. The first chunk assumes this object exists.

## Commit & Pull Request Guidelines

Git history is unavailable in this checkout. Prefer short, imperative subjects such as `Add PCA variance plot`. Describe the analytical change and validation steps in each pull request. Link related issues and include screenshots for plot changes.

Exclude `.RData`, `.Rhistory`, `.Rproj.user/`, and incidental plot files from commits.
