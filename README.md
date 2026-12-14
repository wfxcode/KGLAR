# KGLAR

KGLAR conducted cell type annotation by leveraging single cell RNA sequencing and spatial transcriptomics data via machine learning.
![Fig1.jpg](pipeline.jpg)

## Data

All the data used in this article is shown below:

![Fig2.jpg](dataset.jpg)

We provide a dataset for mouse visual cortex as an example.

## Install
The version under development is available on GitHub and can be installed as follows:

```r
if (!requireNamespace("devtools", quietly = TRUE))
    install.packages("devtools")
devtools::install_github("wfxcode/KGLAR")
```

The demo requires Conda and the Python packages ssNMF and torch. For a fresh setup, run the following once to create the KGLAR-env environment and install its Python dependencies. Then restart R.

```r
KGLAR::installPython()
```

If you already have a working SSLAR-env from an older version, you can skip setup. KGLAR uses KGLAR-env when it exists and falls back to SSLAR-env otherwise.

## Run the KGLAR demo in the mouse visual cortex

```r
library(KGLAR)

# Load the required datasets from the KGLAR package
mouse_vc_sc <- KGLAR::mouse_vc_sc
mouse_vc_st <- KGLAR::mouse_vc_st

# Run KGLAR analysis
res <- KGLAR::run.KGLAR(
  sc_count = mouse_vc_sc$sc_count,        # Single-cell count matrix
  sc_label = mouse_vc_sc$sc_label,        # Single-cell labels
  st_count = mouse_vc_st$st_count,        # Spatial transcriptomics count matrix
  st_position = mouse_vc_st$st_position,  # Spatial positions of spots
  min_cont = 0.03                         # Minimum contamination threshold
)

# Calculate overall performance for refine_comp
res1 <- KGLAR::test_performances(
  test_spots_metadata_mtrx = as.matrix(mouse_vc_st$st_composition),  # Test spots metadata matrix
  spot_composition_mtrx = res$refine_comp                            # Refined composition matrix
)

# Calculate performance for each class in refine_comp
res2 <- KGLAR::each_class_performances(
  test_spots_metadata_mtrx = as.matrix(mouse_vc_st$st_composition),  # Test spots metadata matrix
  spot_composition_mtrx = res$refine_comp                            # Refined composition matrix
)

# Calculate overall performance for pred_comp
res3 <- KGLAR::test_performances(
  test_spots_metadata_mtrx = as.matrix(mouse_vc_st$st_composition),  # Test spots metadata matrix
  spot_composition_mtrx = res$pred_comp                             # Predicted composition matrix
)

# Calculate performance for each class in pred_comp
res4 <- KGLAR::each_class_performances(  # Use a different variable name to avoid overwriting res2
  test_spots_metadata_mtrx = as.matrix(mouse_vc_st$st_composition),  # Test spots metadata matrix
  spot_composition_mtrx = res$pred_comp                             # Predicted composition matrix
)
```
