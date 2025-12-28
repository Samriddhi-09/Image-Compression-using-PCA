library(jpeg)
library(ggplot2)
library(gridExtra)

# Function to perform PCA-based image compression and visualization
compress_image_pca <- function(image_path, num_components) {
  # Read the image
  img <- readJPEG(image_path)
  
  # Convert to grayscale by averaging the RGB channels
  grayscale_img <- (img[,,1] + img[,,2] + img[,,3]) / 3
  
  # Perform PCA
  pca_result <- prcomp(grayscale_img, center = TRUE, scale. = FALSE)
  
  # Extract Eigenvalues (Squared Standard Deviations)
  eigenvalues <- pca_result$sdev^2
  
  # Calculate Variance Explained
  variance_explained <- eigenvalues / sum(eigenvalues)

  # Create a DataFrame for reference
  eigen_data <- data.frame(
    Principal_Component = 1:length(eigenvalues),
    Eigenvalue = eigenvalues,
    Variance_Explained = variance_explained,
    Cumulative_Variance = cumsum(variance_explained)
  )

  # Print Eigenvalues and Variance Explained
  print("Eigenvalues and Variance Explained:")
  print(eigen_data)

  # **Find the Elbow Point**
  elbow_point <- which.max(diff(diff(variance_explained))) + 1  

  # Scree Plot (with elbow point)
  scree_plot <- ggplot(eigen_data, aes(x = Principal_Component, y = Variance_Explained)) +
    geom_line(color = "blue") + 
    geom_point(color = "red") +
    geom_vline(xintercept = elbow_point, color = "black", linetype = "dashed") +  # Mark elbow
    ggtitle("Scree Plot with Elbow Point") + 
    xlab("Principal Components") + ylab("Proportion of Variance")

  # Cumulative Variance Plot
  cumulative_plot <- ggplot(eigen_data, aes(x = Principal_Component, y = Cumulative_Variance)) +
    geom_line(color = "green") + geom_point(color = "black") +
    ggtitle("Cumulative Variance Explained") +
    xlab("Number of Principal Components") + ylab("Cumulative Variance")

  # Elbow Plot (Variation of Eigenvalues)
  elbow_plot <- ggplot(eigen_data, aes(x = Principal_Component, y = Eigenvalue)) +
    geom_line(color = "purple") + geom_point(color = "orange") +
    geom_vline(xintercept = elbow_point, color = "black", linetype = "dashed") +  # Mark elbow
    ggtitle("Elbow Plot: Eigenvalues vs Components") +
    xlab("Principal Components") + ylab("Eigenvalues")

  # Display all three plots
  grid.arrange(scree_plot, cumulative_plot, elbow_plot, ncol = 3)

  # Reconstruct the image using num_components principal components
  reduced_img <- pca_result$x[, 1:num_components] %*% t(pca_result$rotation[, 1:num_components])
  
  # Normalize the reconstructed image for proper visualization
  compressed_img <- (reduced_img - min(reduced_img)) / (max(reduced_img) - min(reduced_img))
  
  # Save the compressed image
  writeJPEG(compressed_img, "compressed_image.jpg")

  # Display the first few principal component images
  par(mfrow = c(2, 3))  # Arrange in 2 rows, 3 columns
  for (i in 1:6) {  # Show first 6 principal components
    pc_img <- matrix(pca_result$rotation[, i], nrow = nrow(grayscale_img))
    image(t(apply(pc_img, 2, rev)), col = gray.colors(255), main = paste("PC", i))
  }

  # Return everything
  return(list(
    pca_result = pca_result, 
    compressed_img = compressed_img, 
    eigen_data = eigen_data,  # Returns the eigenvalues and variance explained
    scree_plot = scree_plot,
    elbow_plot = elbow_plot
  ))
}

# Example usage
image_path <- "C:\\Users\\abcha\\Downloads\\download (1).jpeg"  # Replace with your actual image path
num_components <- 20  # Adjust for compression level

pca_output <- compress_image_pca(image_path, num_components)

# Print the eigenvalues and variance explained outside the function
print(pca_output$eigen_data)

# Print elbow plot separately if needed
print(pca_output$elbow_plot)
