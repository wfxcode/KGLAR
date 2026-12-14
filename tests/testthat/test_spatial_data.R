test_that("the mouse visual cortex demo returns both estimates and all evaluations", {
  skip_if_not(reticulate::py_module_available("ssnmf"), "Python package ssNMF is unavailable")
  skip_if_not(reticulate::py_module_available("torch"), "Python package torch is unavailable")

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
  res1 <- test_performances(
    test_spots_metadata_mtrx = as.matrix(mouse_vc_st$st_composition),  # Test spots metadata matrix
    spot_composition_mtrx = res$refine_comp                            # Refined composition matrix
  )

  # Calculate performance for each class in refine_comp
  res2 <- each_class_performances(
    test_spots_metadata_mtrx = as.matrix(mouse_vc_st$st_composition),  # Test spots metadata matrix
    spot_composition_mtrx = res$refine_comp                            # Refined composition matrix
  )

  # Calculate overall performance for pred_comp
  res3 <- test_performances(
    test_spots_metadata_mtrx = as.matrix(mouse_vc_st$st_composition),  # Test spots metadata matrix
    spot_composition_mtrx = res$pred_comp                             # Predicted composition matrix
  )

  # Calculate performance for each class in pred_comp
  res4 <- each_class_performances(  # Use a different variable name to avoid overwriting res2
    test_spots_metadata_mtrx = as.matrix(mouse_vc_st$st_composition),  # Test spots metadata matrix
    spot_composition_mtrx = res$pred_comp                             # Predicted composition matrix
  )

  expect_false(is.null(res$refine_comp))
  expect_false(is.null(res$pred_comp))
  expect_true(all(vapply(list(res1, res2, res3, res4), Negate(is.null), logical(1))))
})
