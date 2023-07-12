clc
clear all
close all

%%%%%%%%%%%%%%%%%%%
markers(1,:)='ro';
markers(2,:)='bx';
markers(3,:)='g*';
markers(4,:)='cs';
markers(5,:)='md';
markers(6,:)='rx';
markers(7,:)='bs';
markers(8,:)='gd';
markers(9,:)='c*';
markers(10,:)='mx';
%%%%%%%%%%%%%%%%%%%

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%DATASETS

%% points in 3D
% points = generateEllipses();
% vt = points(:,1:3)';
% DS = '3d';

%% Two columns: x values, y values
%% vt is 2*900
% load('Circle.mat');
% vt = X(:,1:2)';
% DS = 'circle';

%% Three columns: x and y, third is (correct) cluster label
%% vt is 2*312
load('Spiral.mat');
vt = X(:,1:2)';
DS = 'spiral';
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%Similarity function
sigma = 1;
norm2 = @(x) (x(1,:).*x(1,:)+x(2,:).*x(2,:));
similarity = @(x1,x2,sigma) exp(-norm2(x2 - x1)./(2*sigma^2));

%k-nearest neighbor similarity graph and adjacency matrix
for k=[10,20,40]

    N = size(vt,2);
    W = spalloc(N,N,N*k*2);
    for i=1:N
        sij=similarity(vt(:,i),vt,sigma);
        [vals,idx]=maxk(sij,k+1);            % k+1 bcz the point itself should be in the similarity set
        W(i,idx(idx ~=i)) = vals(idx~=i);
        W(idx(idx ~=i),i) = vals(idx~=i);
    end
    
    % building the Laplacian Matrix
    d=sum(W,2);
    D = diag(d);
    L = D - W;

    % figure
    % spy(W);
    % titleString = sprintf('K-Nearest Neighbor adjacency matrix for k=%d',k);
    % title(titleString);

    % Number of connected components, plot 2 smallest eigenvectors

    [eigV,eigD] =eigs(L,10,'smallestabs');
    eigD = diag(eigD);
    [eigD,indx] = sort(eigD);
    eigV = eigV(:,indx);
    i0 = sum(eigD<1.0e-6);
    s = sprintf('The graph (k=%d) has %d connected components!',k,i0);
    display(s)
    figure
    plot([zeros(N,1),eigV(:,1:3)]);
    titleString = sprintf('EigenVectors for smallest Eigenvalues for k=%d',k);
    title(titleString);

    figure
    plot(eigD)
    display(eigD)
    titleString = sprintf('Eigenvalues for k=%d',k);
    title(titleString);


    % For the circle dataset
    %suitable number of clusters for k=10 : M=3
    %suitable number of clusters for k=20 : M=2
    %suitable number of clusters for k=40 : M=2
    if k==10 && strcmp(DS,'circle')
        M=3;
    elseif strcmp(DS,'circle')
        M=2;
    end

    % For the spiral dataset
    %suitable number of clusters for k=10 : M=3
    %suitable number of clusters for k=20 : M=1
    %suitable number of clusters for k=40 : M=1
    if k==10 && strcmp(DS,'spiral')
        M=3;
    elseif strcmp(DS,'spiral')
        M=1;
    elseif strcmp(DS,'3d')
        M=2;    
    end

    %Spectral Clustering:

    [U,eigD] =eigs(L,M,'smallestabs');

    idx = kmeans(U,M);
    figure
    hold on
    for i=1:M
        plot(vt(1,idx==i),vt(2,idx==i),markers(i,:));
    end
    titleString = sprintf('Clusters for k=%d',k);
    title(titleString);
    hold off

end
% 
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%experimenting with MATLAB spectralcluster
% M = 3;
% figure
% idx = spectralcluster(vt',M);
% gscatter(vt(1,:),vt(2,:),idx)
% titleString = sprintf('%d clusters with spectralcluster function.',M);
% title(titleString);
% 
% figure
% idx = spectralcluster(vt',M,"SimilarityGraph","epsilon","Radius",1.6);
% gscatter(vt(1,:),vt(2,:),idx)
% titleString = sprintf('%d clusters with spectralcluster (radius 1.6).',M);
% title(titleString);
% 
% figure
% idx = spectralcluster(vt',M,"SimilarityGraph","knn","NumNeighbors",5);
% gscatter(vt(1,:),vt(2,:),idx)
% titleString = sprintf('%d clusters with spectralcluster (knn 5).',M);
% title(titleString);
% 
% figure
% idx = spectralcluster(vt',M,"SimilarityGraph","knn","KNNGraphType","mutual");
% gscatter(vt(1,:),vt(2,:),idx)
% titleString = sprintf('%d clusters with spectralcluster (knn Mutual).',M);
% title(titleString);
% %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% % experimenting with MATLAB kmeans
% % 2 cluseters good with circles 3 fails
% % 3 clusters fail with spirals
% figure
% idx = kmeans(vt',M);
% gscatter(vt(1,:),vt(2,:),idx)
% titleString = sprintf('%d clusters with kmeans.',M);
% title(titleString);
% %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Hierarchical clustering
%fails on cirlcles,works on spiral
% M=3;
% idx = clusterdata(vt','Maxclust',M); 
% gscatter(vt(1,:),vt(2,:),idx)
% titleString = sprintf('%d clusters with Hierarchical clustering.',M);
% title(titleString);




