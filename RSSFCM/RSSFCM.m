function [centers, U, s, kesi] = RSSFCM(r, num_data, num_clusters, iter, dataSet, fj, uij, centers, class)
% RSSFCM: Regularized Semi-Supervised Fuzzy C-Means clustering algorithm
%
% Inputs:
%   r - Regularization parameter
%   num_data - Number of data samples
%   num_clusters - Number of clusters
%   iter - Maximum number of iterations
%   dataSet - Feature matrix of the dataset (num_data x num_features)
%   fj - Semi-supervised auxiliary parameter matrix
%   uij - Initial membership matrix from semi-supervised information
%   centers - Initial cluster centers (num_clusters x num_features)
%   class - True class labels for evaluation
%
% Outputs:
%   centers - Final cluster centers after convergence
%   U - Final membership matrix (num_clusters x num_data)
%   s - Distance scaling matrix (num_data x num_clusters)
%   kesi - 95th percentile of distances (threshold for capped L1 norm)

%% Initialization
tt = clock;  % Record start time for algorithm runtime calculation
epsilon = 1e-6;  % Convergence threshold for cluster centers
count = 0;  % Iteration counter
H = zeros(num_data, num_clusters);  % Intermediate matrix for distance calculations
s = ones(num_data, num_clusters);  % Initialize scaling matrix with ones
Y = pdist2(dataSet, centers);  % Initial distance matrix between data and centers

%% Calculate kesi: 95th percentile of all data-to-center distances
% Compute distance from each data point to all cluster centers
all_distances = pdist2(dataSet, centers);
% Flatten distance matrix to 1D array (includes all data-to-center distances)
all_distances = all_distances(:);
% Calculate 95th percentile, excluding zero distances to avoid extreme value bias
kesi = prctile(all_distances(all_distances > 0), 95);

%% Main clustering loop
for a = 1:iter
    count = count + 1;  % Increment iteration counter
    
    %% Update membership matrix U
    for i = 1:num_data  % Iterate over each data sample
        for k = 1:num_clusters  % Iterate over each cluster
            % Calculate distance between current data point and cluster center
            dist = norm(dataSet(i, :) - centers(k, :));
            
            % Update scaling factor s based on distance relative to kesi (capped L1 norm logic)
            if dist <= kesi
                s(i, k) = 2 * dist;  % Scaling factor for distances within threshold
            else
                s(i, k) = 0;  % Zero scaling for distances beyond threshold
            end
        end
        
        % Update intermediate matrix H (distance matrix element-wise multiplied by scaling matrix)
        H = pdist2(dataSet, centers) .* s;
        
        % Compute projection vector for simplex projection (incorporates semi-supervised info)
        B(:, i) = (6 * r * fj(i) .* (1 + fj(i)) .* uij(:, i) - H(i, :)') ...
                  ./ (2 * r .* ((1 + fj(i)) .^ 2));
        
        % Project vector B onto the simplex to ensure valid membership probabilities (sum to 1)
        [U(:, i), ~] = EProjSimplex_new(B(:, i), 1);
    end
    
    %% Update cluster centers
    for j = 1:num_clusters  % Iterate over each cluster
        % Weighted membership values (incorporating scaling factors)
        u_ij_m = U(j, :) .* s(:, j)';
        sum_u_ij = sum(u_ij_m);  % Sum of weighted memberships for the cluster
        
        % Update center as weighted average of data points
        centers(j, :) = u_ij_m * dataSet ./ sum_u_ij;
    end
    
    %% Convergence check
    if a > 1  % Skip check for first iteration
        % Stop if change in cluster centers is below threshold
        if norm(newcenters - centers) < epsilon
            break;
        end
    end
    newcenters = centers;  % Store current centers for next iteration's comparison
end

%% Visualization of clustering results
figure;
hold on;

% Define bright, distinct colors for clusters
colors_rgb = [
    1 0 0;        % Bright red
    0 1 0;        % Bright green
    0 0 1;        % Bright blue
    0 1 1;        % Bright cyan
    1 0 1;        % Bright magenta
    1 1 0;        % Bright yellow
    0 0 0;        % Black
    0.7 0.7 0.7;  % Light gray
    1 0.5 0;      % Bright orange
    0.75 0 0.75;  % Bright purple
    0.75 0.35 0.35; % Bright brown
    1 0.7 0.75;   % Bright pink
    0.7 0.7 0;    % Bright olive
    0 0.75 0.75;  % Bright teal
    0.6 0.6 0.6   % Light gray
];

marker_size = 6;  % Size of data points in plot
[~, maxUIdx] = max(U, [], 1);  % Determine cluster assignment (max membership)

% Plot clustered data using first two features
gscatter(dataSet(:, 1), dataSet(:, 2), maxUIdx, colors_rgb(1:num_clusters, :), '.', marker_size);

hold off;
box off;  % Remove plot box

% Configure axis appearance
set(gca, 'LineWidth', 1, 'FontWeight', 'bold', 'FontSize', 6, ...
    'XColor', [0 0 0], 'YColor', [0 0 0]);

% Add legend
l1 = legend('Class 1', 'Class 2', 'Class 3', 'Class 4', 'Class 5', ...
    'Class 6', 'Class 7', 'Class 8', 'Class 9');
set(l1, 'Fontname', 'Times New Roman', 'FontSize', 6, 'FontWeight', 'bold');
legend boxoff;  % Remove legend box

% Add axis labels
xlabel('Attribute 1', 'fontname', 'Times New Roman', 'fontsize', 6, ...
    'fontweight', 'bold', 'color', [0 0 0]);
ylabel('Attribute 2', 'fontname', 'Times New Roman', 'fontsize', 6, ...
    'fontweight', 'bold', 'color', [0 0 0]);

%% Clustering performance evaluation
new_class = maxUIdx;  % Final cluster assignments

% Calculate evaluation metrics (accuracy, precision, recall, ARI, NMI)
[~, ACC, PE, RE, ARI, NMI] = accuray_measures(new_class, class);

% Print evaluation results
fprintf('Accuracy (ACC): %.4f\n', ACC);
fprintf('Precision (PE): %.4f\n', PE);
fprintf('Recall (RE): %.4f\n', RE);
fprintf('Adjusted Rand Index (ARI): %.4f\n', ARI);
fprintf('Normalized Mutual Information (NMI): %.4f\n', NMI);

% Print runtime and number of iterations
disp(['RSSSFCHM_First runtime: ', num2str(etime(clock, tt))]);
fprintf('RSSSFCHM_First number of iterations: %d\n', count);
end