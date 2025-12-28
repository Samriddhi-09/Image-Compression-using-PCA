This project demonstrates image compression using Principal Component Analysis (PCA), a classical dimensionality reduction technique. PCA reduces the storage and computational requirements of images by projecting high-dimensional pixel data onto a lower-dimensional subspace while preserving maximum variance.

The image is first transformed into a grey scaled image then numerical matrix, followed by mean centering and eigen decomposition of the covariance matrix. By retaining only the top k principal components, the image is reconstructed with significantly fewer features, achieving compression with minimal loss of visual quality.

This project highlights the trade-off between compression ratio and reconstruction error, making PCA a useful baseline method for understanding compression, feature extraction, and variance preservation in image data.

Key Concepts Used:

Dimensionality reduction

Eigenvalues and eigenvectors

Variance preservation

Image reconstruction and compression error

Applications:

Image storage optimization

Feature extraction for computer vision

Noise reduction
