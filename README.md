# Spectral Clustering

A MATLAB implementation of spectral clustering applied to non-convex datasets where classical methods like k-means fail.

## Theory

Spectral clustering treats the data as a graph. Each point is a node, and edges are weighted by a similarity function (here, a Gaussian kernel restricted to k-nearest neighbors):

$$w_{ij} = \exp\left(-\frac{\|x_i - x_j\|^2}{2\sigma^2}\right)$$

From the weighted adjacency matrix `W` and the degree matrix `D = diag(W·1)`, we build the unnormalized graph Laplacian:

$$L = D - W$$

`L` is symmetric positive semi-definite. Its key property: **the multiplicity of the zero eigenvalue equals the number of connected components of the graph**, and the corresponding eigenvectors are indicators of those components.

For data with a clean cluster structure, the smallest `M` eigenvectors of `L` embed the points into a space where clusters become linearly separable. Running k-means on this embedding recovers the clusters — even when they are intertwined (spirals, concentric circles) in the original space.

## Usage

Open `spectral_clustering.m` in MATLAB, uncomment the desired dataset block (Circle, Spiral, or 3D ellipses), and run. The script sweeps `k ∈ {10, 20, 40}` for the k-NN graph and plots eigenvalues, eigenvectors, and the resulting clusters.
