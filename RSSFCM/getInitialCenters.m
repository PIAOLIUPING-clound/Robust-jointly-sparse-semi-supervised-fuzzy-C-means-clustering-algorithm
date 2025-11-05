function [centers] = getInitialCenters(clusterName, dataSet)
% getInitialCenters: Provides pre-defined initial cluster centers for specific datasets
%                    to initialize semi-supervised clustering algorithms (e.g., RSSFCM).
%
% Inputs:
%   clusterName - Name of the target dataset (e.g., 'iris', 'wine', 'blobs')
%   dataSet - Feature matrix of the dataset (only used for datasets where centers are 
%             sampled directly from data, e.g., 'Yale', 'Jaffe50')
%
% Output:
%   centers - Initial cluster centers matrix (num_clusters x num_features)

% Select pre-defined initial centers based on the target dataset
switch clusterName
    % ------------------------------ lsun Dataset ------------------------------
    case 'lsun'
        centers = [
            3.611238, 0.584716;    % Center for Cluster 1 (2 features)
            1.142235, 4.972135;    % Center for Cluster 2 (2 features)
            2.379583, 1.876676;    % Center for Cluster 3 (2 features)
        ];

    % ------------------------------ Cirle_2classes Dataset ------------------------------
    case 'Cirle_2classes'
        centers = [
            0.896829313, -0.37992805;  % Center for Cluster 1 (2 features)
            -1.069483096, -0.010032078;% Center for Cluster 2 (2 features)
        ];

    % ------------------------------ Iris Dataset ------------------------------
    case 'iris'
        centers = [
            5.1, 3.5, 1.4, 0.2;   % Center for Cluster 1 (sepal length, sepal width, petal length, petal width)
            6.8, 2.8, 4.8, 1.4;   % Center for Cluster 2 (4 features)
            7.2, 3, 5.8, 1.6;     % Center for Cluster 3 (4 features)
        ];

    % ------------------------------ Banana Dataset ------------------------------
    case 'banana'
        centers = [
            0.0343, -1.18;    % Center for Cluster 1 (2 features)
            0.524, -0.231;    % Center for Cluster 2 (2 features)
        ];

    % ------------------------------ Cassini Dataset ------------------------------
    case 'cassini'
        centers = [
            0.656181832, -1.155855275;% Center for Cluster 1 (2 features)
            1.274785462, 0.892992909; % Center for Cluster 2 (2 features)
            0.064432094, -0.244168849;% Center for Cluster 3 (2 features)
        ];

    % ------------------------------ Wine Dataset ------------------------------
    case 'wine'
        centers = [
            % Center for Cluster 1 (13 features: alcohol, malic acid, ash, etc.)
            14.23, 1.71, 2.43, 15.6, 127, 2.8, 3.06, 0.28, 2.29, 5.64, 1.04, 3.92, 1065;
            % Center for Cluster 2 (13 features)
            12.16, 1.61, 2.31, 22.8, 90, 1.78, 1.69, 0.43, 1.56, 2.45, 1.33, 2.26, 495;
            % Center for Cluster 3 (13 features)
            13.32, 3.24, 2.38, 21.5, 92, 1.93, 0.76, 0.45, 1.25, 8.42, 0.55, 1.62, 650;
        ];

    % ------------------------------ ds3c3s6 Dataset ------------------------------
    case 'ds3c3s6'
        centers = [
            0.05896, 0.1562;     % Center for Cluster 1 (2 features)
            0.08926, 0.09896;    % Center for Cluster 2 (2 features)
            0.17007, 0.21007;    % Center for Cluster 3 (2 features)
            0.26434, 0.04508;    % Center for Cluster 4 (2 features)
            0.27108, 0.06865;    % Center for Cluster 5 (2 features)
            0.30138, 0.02152;    % Center for Cluster 6 (2 features)
        ];

    % ------------------------------ zelnik Dataset ------------------------------
    case 'zelnik'
        centers = [
            0.4529, 0.5298;     % Center for Cluster 1 (2 features)
            0.5419, 0.6056;     % Center for Cluster 2 (2 features)
            0.6207, 0.7895;     % Center for Cluster 3 (2 features)
        ];

    % ------------------------------ d6 Dataset ------------------------------
    case 'd6'
        centers = [
            2.121004057, 1.50705689;  % Center for Cluster 1 (2 features)
            1.002086865, -0.09796158; % Center for Cluster 2 (2 features)
            2.062472342, -0.021635571;% Center for Cluster 3 (2 features)
            3.092094358, 0.064290991; % Center for Cluster 4 (2 features)
        ];

    % ------------------------------ DS850 Dataset ------------------------------
    case 'DS850'
        centers = [
            2.8344, 0.9064;      % Center for Cluster 1 (2 features)
            3.045457, 3.725257;  % Center for Cluster 2 (2 features)
            1.554765, 3.235084;  % Center for Cluster 3 (2 features)
            0.989883, 1.458098;  % Center for Cluster 4 (2 features)
            2.886, 5.5345;       % Center for Cluster 5 (2 features)
        ];

    % ------------------------------ DS850_noise Dataset ------------------------------
    case 'DS850_noise'
        centers = [
            2.8344, 0.9064;      % Center for Cluster 1 (2 features)
            3.045457, 3.725257;  % Center for Cluster 2 (2 features)
            1.554765, 3.235084;  % Center for Cluster 3 (2 features)
            0.989883, 1.458098;  % Center for Cluster 4 (2 features)
            2.886, 5.5345;       % Center for Cluster 5 (2 features)
            1.6588, 4.7239;      % Center for Cluster 6 (2 features, accounts for noise)
        ];

    % ------------------------------ spiral Dataset ------------------------------
    case 'spiral'
        centers = [
            31.9500, 7.9500;     % Center for Cluster 1 (2 features)
            28.5000, 10.6000;    % Center for Cluster 2 (2 features)
            3.9500, 19.5500;     % Center for Cluster 3 (2 features)
        ];

    % ------------------------------ seeds Dataset ------------------------------
    case 'seeds'
        centers = [
            % Center for Cluster 1 (7 features: area, perimeter, compactness, etc.)
            15.26, 14.84, 0.871, 5.763, 3.312, 2.221, 5.22;
            % Center for Cluster 2 (7 features)
            18.94, 16.49, 0.875, 6.445, 3.639, 5.064, 6.362;
            % Center for Cluster 3 (7 features)
            12.05, 13.41, 0.8416, 5.267, 2.847, 4.988, 5.046;
        ];

    % ------------------------------ hepta Dataset ------------------------------
    case 'hepta'
        centers = [
            -0.000731, 0.048211, 0.069198;   % Center for Cluster 1 (3 features)
            2.425059, -0.206822, -0.263965;  % Center for Cluster 2 (3 features)
            -2.632916, 0.683901, -0.153258;  % Center for Cluster 3 (3 features)
            -0.003839, 3.107724, -0.876719;  % Center for Cluster 4 (3 features)
            0.053112, -3.69483, -0.446254;   % Center for Cluster 5 (3 features)
            0.58395, 0.25262, 3.164447;      % Center for Cluster 6 (3 features)
            0.033866, 0.301424, -2.949164;   % Center for Cluster 7 (3 features)
        ];

    % ------------------------------ tetra Dataset ------------------------------
    case 'tetra'
        centers = [
            1.295428, 0.050829, -0.385217;  % Center for Cluster 1 (3 features)
            -0.334362, 0.630225, -0.218926; % Center for Cluster 2 (3 features)
            -1.002276, -1.280361, 0.045153; % Center for Cluster 3 (3 features)
            -0.392902, 0.354988, 1.178024;  % Center for Cluster 4 (3 features)
        ];

    % ------------------------------ 2sp2glob Dataset ------------------------------
    case '2sp2glob'
        centers = [
            12.01918, 8.443698;    % Center for Cluster 1 (2 features)
            19.857087, 21.9601;    % Center for Cluster 2 (2 features)
            34.2027, 27.66815;     % Center for Cluster 3 (2 features)
        ];

    % ------------------------------ longsquare Dataset ------------------------------
    case 'longsquare'
        centers = [
            17.6005, 8.0358;       % Center for Cluster 1 (2 features)
            10.9564, 12.7596;      % Center for Cluster 2 (2 features)
            6.20047, 9.22588;      % Center for Cluster 3 (2 features)
            -4.8017, -0.394075;    % Center for Cluster 4 (2 features)
            -0.292874, -4.68036;   % Center for Cluster 5 (2 features)
            15.464, 19.4409;       % Center for Cluster 6 (2 features)
        ];

    % ------------------------------ triangle1 Dataset ------------------------------
    case 'triangle1'
        centers = [
            10.6427, 13.294;       % Center for Cluster 1 (2 features)
            -8.41777, 11.9129;     % Center for Cluster 2 (2 features)
            -8.03232, -10.1793;    % Center for Cluster 3 (2 features)
            2.26655, 7.76114;      % Center for Cluster 4 (2 features)
        ];

    % ------------------------------ yeast Dataset ------------------------------
    case 'yeast'
        centers = [
            % Center for Cluster 1 (8 features: Mcg, Gvh, Alv, etc.)
            0.51, 0.4, 0.56, 0.17, 0.5, 0.5, 0.49, 0.22;
            % Center for Cluster 2 (8 features)
            0.75, 0.69, 0.48, 0.13, 0.5, 0, 0.57, 0.4;
            % Center for Cluster 3 (8 features)
            0.77, 0.73, 0.49, 0.46, 0.5, 0, 0.38, 0.22;
            % Center for Cluster 4 (8 features)
            0.85, 0.66, 0.49, 0.18, 0.5, 0, 0.51, 0.22;
            % Center for Cluster 5 (8 features)
            0.58, 0.76, 0.4, 0.37, 0.5, 0, 0.54, 0.3;
            % Center for Cluster 6 (8 features)
            0.55, 0.42, 0.34, 0.3, 0.5, 0, 0.52, 0.22;
            % Center for Cluster 7 (8 features)
            0.46, 0.61, 0.55, 0.29, 0.5, 0, 0.49, 0.22;
            % Center for Cluster 8 (8 features)
            0.4, 0.38, 0.53, 0.16, 0.5, 0, 0.52, 0.27;
        ];

    % ------------------------------ chainlink Dataset ------------------------------
    case 'chainlink'
        centers = [
            0.5239898, -0.941104, 0.03776228;  % Center for Cluster 1 (3 features)
            0.07686638, 0.3194821, 0.7807006;  % Center for Cluster 2 (3 features)
        ];

    % ------------------------------ circle Dataset ------------------------------
    case 'circle'
        centers = [
            -0.511972855, -0.142399903;  % Center for Cluster 1 (2 features)
            0.667703837, -0.927613508;   % Center for Cluster 2 (2 features)
        ];

    % ------------------------------ zelnik6 Dataset ------------------------------
    case 'zelnik6'
        centers = [
            0.43200196, 0.756130736;   % Center for Cluster 1 (2 features)
                        0.427279692, 0.24582162;    % Center for Cluster 2 (2 features)
            0.366410835, 0.814139202;    % Center for Cluster 3 (2 features)
        ];

    % ------------------------------ zelnik1 Dataset ------------------------------
    case 'zelnik1'
        centers = [
            0.454460906, 0.515154802;   % Center for Cluster 1 (2 features)
            0.544456208, 0.615274427;   % Center for Cluster 2 (2 features)
            0.399863952, 0.844064744;   % Center for Cluster 3 (2 features)
        ];

    % ------------------------------ zelnik1_noise Dataset ------------------------------
    case 'zelnik1_noise'
        centers = [
            0.454460906, 0.515154802;   % Center for Cluster 1 (2 features)
            0.544456208, 0.615274427;   % Center for Cluster 2 (2 features)
            0.399863952, 0.844064744;   % Center for Cluster 3 (2 features)
            5.7942, 1.8686;             % Center for Cluster 4 (2 features, accounts for noise)
        ];

    % ------------------------------ DS-577 Dataset ------------------------------
    case 'DS-577'
        centers = [
            4.489013, 3.949385;         % Center for Cluster 1 (2 features)
            0.931745, 0.951613;         % Center for Cluster 2 (2 features)
            0.616688, 3.896664;         % Center for Cluster 3 (2 features)
        ];

    % ------------------------------ 2dnormals Dataset ------------------------------
    case '2dnormals'
        centers = [
            1.296903131, 1.371950441;   % Center for Cluster 1 (2 features)
            -1.462359819, -1.706393486; % Center for Cluster 2 (2 features)
        ];

    % ------------------------------ glass Dataset ------------------------------
    case 'glass'
        centers = [
            % Center for Cluster 1 (9 features: refractive index, Na, Mg, Al, etc.)
            1.51755, 12.71, 3.42, 1.2, 73.2, 0.59, 8.64, 0, 0;
            % Center for Cluster 2 (9 features)
            1.5164, 12.55, 3.48, 1.87, 73.23, 0.63, 8.08, 0, 0.09;
            % Center for Cluster 3 (9 features)
            1.52127, 14.32, 3.9, 0.83, 71.5, 0, 9.49, 0, 0;
            % Center for Cluster 4 (9 features)
            1.52151, 11.03, 1.71, 1.56, 73.44, 0.58, 11.62, 0, 0;
            % Center for Cluster 5 (9 features)
            1.51829, 14.46, 2.24, 1.62, 72.38, 0, 9.26, 0, 0;
            % Center for Cluster 6 (9 features)
            1.51531, 14.38, 0, 2.66, 73.1, 0.04, 9.08, 0.64, 0;
        ];

    % ------------------------------ unbalance Dataset ------------------------------
    case 'unbalance'
        centers = [
            209086, 349496;             % Center for Cluster 1 (2 features)
            537097, 303257;             % Center for Cluster 2 (2 features)
            439196, 402696;             % Center for Cluster 3 (2 features)
            451412, 295370;             % Center for Cluster 4 (2 features)
            484023, 352626;             % Center for Cluster 5 (2 features)
            150639, 352104;             % Center for Cluster 6 (2 features)
            540005, 388075;             % Center for Cluster 7 (2 features)
            181450, 385463;             % Center for Cluster 8 (2 features)
        ];

    % ------------------------------ wdbc Dataset ------------------------------
    case 'wdbc'
        centers = [
            % Center for Cluster 1 (30 features: mean radius, mean texture, etc.)
            18.65, 17.6, 123.7, 1076, 0.1099, 0.1686, 0.1974, 0.1009, 0.1907, 0.06049, ...
            0.6289, 0.6633, 4.293, 71.56, 0.006294, 0.03994, 0.05554, 0.01695, 0.02428, ...
            0.003535, 22.82, 21.32, 150.6, 1567, 0.1679, 0.509, 0.7345, 0.2378, 0.3799, 0.09185;
            % Center for Cluster 2 (30 features)
            12.72, 13.78, 81.78, 492.1, 0.09667, 0.08393, 0.01288, 0.01924, 0.1638, 0.061, ...
            0.1807, 0.6931, 1.34, 13.38, 0.006064, 0.0118, 0.006564, 0.007978, 0.01374, ...
            0.001392, 13.5, 17.48, 88.54, 553.7, 0.1298, 0.1472, 0.05233, 0.06343, 0.2369, 0.06922;
        ];

    % ------------------------------ blobs Dataset ------------------------------
    case 'blobs'
        centers = [
            -1.095326747, -1.197424757; % Center for Cluster 1 (2 features)
            0.670723517, -1.257116983;  % Center for Cluster 2 (2 features)
            0.552266719, 1.193451249;   % Center for Cluster 3 (2 features)
        ];

    % ------------------------------ blobs_noise Dataset ------------------------------
    case 'blobs_noise'
        centers = [
            -1.095326747, -1.197424757; % Center for Cluster 1 (2 features)
            0.670723517, -1.257116983;  % Center for Cluster 2 (2 features)
            0.552266719, 1.193451249;   % Center for Cluster 3 (2 features)
            -1.3904, -0.6037;           % Center for Cluster 4 (2 features, accounts for noise)
        ];

    % ------------------------------ aggregation Dataset ------------------------------
    case 'aggregation'
        centers = [
            5.2, 2.15;                  % Center for Cluster 1 (2 features)
            6.2, 12.55;                 % Center for Cluster 2 (2 features)
            10.5, 28.35;                % Center for Cluster 3 (2 features)
            22.55, 23.5;                % Center for Cluster 4 (2 features)
            11.8, 8.95;                 % Center for Cluster 5 (2 features)
            35.55, 5.35;                % Center for Cluster 6 (2 features)
            35.95, 19.85;               % Center for Cluster 7 (2 features)
        ];

    % ------------------------------ vehicl Dataset ------------------------------
    case 'vehicl'
        centers = [
            % Center for Cluster 1 (18 features: compactness, circularity, etc.)
            83, 36, 54, 119, 57, 6, 128, 53, 18, 125, 143, 238, 139, 82, 6, 3, 179, 183;
            % Center for Cluster 2 (18 features)
            94, 45, 89, 213, 71, 5, 186, 35, 22, 145, 204, 533, 182, 71, 4, 13, 195, 198;
            % Center for Cluster 3 (18 features)
            98, 55, 101, 219, 69, 11, 225, 30, 25, 178, 231, 748, 216, 74, 6, 14, 187, 195;
            % Center for Cluster 4 (18 features)
            89, 42, 85, 144, 58, 10, 152, 44, 19, 144, 173, 345, 161, 72, 8, 13, 187, 197;
        ];

    % ------------------------------ atom Dataset ------------------------------
    case 'atom'
        centers = [
            6.317842, -5.627168, -50.04882; % Center for Cluster 1 (3 features)
            -3.93839, 0.2432051, 2.127694;  % Center for Cluster 2 (3 features)
        ];

    % ------------------------------ t7 Dataset ------------------------------
    case 't7'
        centers = [
            510.135986, 388.493988;     % Center for Cluster 1 (2 features)
            663.327026, 310.811005;     % Center for Cluster 2 (2 features)
            441.19101, 51.228001;       % Center for Cluster 3 (2 features)
            475.539001, 181.223999;     % Center for Cluster 4 (2 features)
            363.654999, 317.174988;     % Center for Cluster 5 (2 features)
            153.397003, 302.803009;     % Center for Cluster 6 (2 features)
            452.058014, 308.240997;     % Center for Cluster 7 (2 features)
            202.485992, 53.570999;      % Center for Cluster 8 (2 features)
            245.087997, 117.070999;     % Center for Cluster 9 (2 features)
        ];

    % ------------------------------ am128 Dataset ------------------------------
    case 'am128'
        centers = [
            47.7401, 45.9898;           % Center for Cluster 1 (2 features)
            51.1494, 11.3248;           % Center for Cluster 2 (2 features)
            43.1797, 0.0678887;         % Center for Cluster 3 (2 features)
            0.713267, 32.0182;          % Center for Cluster 4 (2 features)
            18.2598, 0;                 % Center for Cluster 5 (2 features)
        ];

    % ------------------------------ cuboids Dataset ------------------------------
    case 'cuboids'
        centers = [
            0.778170153, 0.922574391, 0.933069496; % Center for Cluster 1 (3 features)
            0.926451512, 0.117972235, 0.901843194; % Center for Cluster 2 (3 features)
            0.04410411, 0.086078742, 0.237279913;  % Center for Cluster 3 (3 features)
            0.45619547, 0.533394045, 0.430440897;  % Center for Cluster 4 (3 features)
        ];

    % ------------------------------ hypercube Dataset ------------------------------
    case 'hypercube'
        centers = [
            0.100719574, -0.089916567, 0.008258707; % Center for Cluster 1 (3 features)
            -0.080540955, -0.022798014, 1.231603185;% Center for Cluster 2 (3 features)
            0.283200099, 1.033196181, 0.013313287;  % Center for Cluster 3 (3 features)
            -0.074126235, 1.098602111, 1.057674182; % Center for Cluster 4 (3 features)
            1.098608301, 0.003516583, -0.058744862; % Center for Cluster 5 (3 features)
            1.092831536, 0.077687427, 1.135541584;  % Center for Cluster 6 (3 features)
            1.002329401, 1.017802931, 0.012415127;  % Center for Cluster 7 (3 features)
                        0.986083738, 0.905928033, 0.787534378;  % Center for Cluster 8 (3 features)
        ];

    % ------------------------------ 3MC Dataset ------------------------------
    case '3MC'
        centers = [
            -2.667, 0.611;              % Center for Cluster 1 (2 features)
            1.129, 10.721;              % Center for Cluster 2 (2 features)
            -2.741, 11.898;             % Center for Cluster 3 (2 features)
        ];

    % ------------------------------ ds4c2sc8 Dataset ------------------------------
    case 'ds4c2sc8'
        centers = [
            0.27273, 0.82492;           % Center for Cluster 1 (2 features)
            0.27609, 0.6633;            % Center for Cluster 2 (2 features)
            0.31987, 0.47811;           % Center for Cluster 3 (2 features)
            0.38047, 0.6835;            % Center for Cluster 4 (2 features)
            0.3771, 0.62963;            % Center for Cluster 5 (2 features)
            0.34343, 0.57576;           % Center for Cluster 6 (2 features)
            0.41751, 0.72391;           % Center for Cluster 7 (2 features)
            0.38721, 0.49158;           % Center for Cluster 8 (2 features)
        ];

    % ------------------------------ xor Dataset ------------------------------
    case 'xor'
        centers = [
            0.43102605, -0.941265298, -0.416501309;  % Center for Cluster 1 (3 features)
            0.766569818, 0.476699083, -0.01117778;   % Center for Cluster 2 (3 features)
            0.122255258, -0.171474561, 0.363523836;  % Center for Cluster 3 (3 features)
            0.583404413, 0.055617367, 0.11979088;    % Center for Cluster 4 (3 features)
        ];

    % ------------------------------ vertebral_column Dataset ------------------------------
    case 'vertebral_column'
        centers = [
            % Center for Cluster 1 (6 features: pelvic incidence, pelvic tilt, etc.)
            68.83202098, 22.21848205, 50.09219357, 46.61353893, 105.9851355, -3.530317314;
            % Center for Cluster 2 (6 features)
            41.6469159, 8.835549101, 36.03197484, 32.8113668, 116.5551679, -6.054537956;
            % Center for Cluster 3 (6 features)
            70.95272771, 20.15993121, 62.85910914, 50.7927965, 116.1779325, 32.522331;
        ];

    % ------------------------------ 2sp2glob(2) Dataset ------------------------------
    case '2sp2glob(2)'
        centers = [
            8.083443, 11.35814;         % Center for Cluster 1 (2 features)
            7.11136, 3.85574;           % Center for Cluster 2 (2 features)
            17.41415, 21.70093;         % Center for Cluster 3 (2 features)
            28.8258, 31.74172;          % Center for Cluster 4 (2 features)
        ];

    % ------------------------------ Yale Dataset ------------------------------
    case 'Yale'
        % Initialize centers by sampling specific rows from the Yale dataset (face images)
        centers = [
            dataSet(5, :);   % Center 1: 5th sample from the dataset
            dataSet(15, :);  % Center 2: 15th sample from the dataset
            dataSet(29, :);  % Center 3: 29th sample from the dataset
            dataSet(38, :);  % Center 4: 38th sample from the dataset
            dataSet(50, :);  % Center 5: 50th sample from the dataset
            dataSet(59, :);  % Center 6: 59th sample from the dataset
            dataSet(74, :);  % Center 7: 74th sample from the dataset
            dataSet(86, :);  % Center 8: 86th sample from the dataset
            dataSet(98, :);  % Center 9: 98th sample from the dataset
            dataSet(104, :); % Center 10: 104th sample from the dataset
            dataSet(113, :); % Center 11: 113th sample from the dataset
            dataSet(128, :); % Center 12: 128th sample from the dataset
            dataSet(139, :); % Center 13: 139th sample from the dataset
            dataSet(146, :); % Center 14: 146th sample from the dataset
            dataSet(159, :); % Center 15: 159th sample from the dataset
        ];

    % ------------------------------ Jaffe50 Dataset ------------------------------
    case 'Jaffe50'
        % Initialize centers by sampling specific rows from the Jaffe50 dataset (face images)
        centers = [
            dataSet(10, :);  % Center 1: 10th sample from the dataset
            dataSet(29, :);  % Center 2: 29th sample from the dataset
            dataSet(56, :);  % Center 3: 56th sample from the dataset
            dataSet(80, :);  % Center 4: 80th sample from the dataset
            dataSet(100, :); % Center 5: 100th sample from the dataset
            dataSet(116, :); % Center 6: 116th sample from the dataset
            dataSet(143, :); % Center 7: 143th sample from the dataset
            dataSet(164, :); % Center 8: 164th sample from the dataset
            dataSet(182, :); % Center 9: 182th sample from the dataset
            dataSet(209, :); % Center 10: 209th sample from the dataset
        ];

    % Handle unsupported datasets
    otherwise
        error('Unknown cluster name.');
end
end