% Isotopic Decay & Shielding Design Simulator
clc
clear all
close all

% 1. DATA TABLE
try
    data = readtable('isotopes.csv');
catch
    error('Database file "isotopes.csv" not found.');
end

% 2. ISOTOPE SELECTION (loop until a valid isotope is entered)
while true
    I = input('Enter the isotope symbol (e.g., Cs-137, Co-60): ', 's');
    idx = strcmpi(data.Isotope, strtrim(I));
    
    if any(idx)
        break; % Valid isotope found, exit the loop
    else
        disp('ERROR: Isotope not found in the database.');
        disp('Available isotopes:');
        disp(data.Isotope);
        fprintf('Please try again.\n\n');
    end
end

% 3. EXTRACT DATA FROM CSV
A = data.MolarMass_g_mol(idx);
T = data.HalfLife_years(idx);
fprintf('Isotope found! Molar mass: %.2f g/mol | Half-life: %.4f years\n', A, T);

% 4. USER PARAMETERS & CALCULATIONS
m = input('Enter the released mass of the isotope (g): ');
t_max = input('Enter the maximum simulation time (years): ');

NA = 6.022e23;
N0 = (m / A) * NA;

t = linspace(0, t_max, 1000);
lambda = log(2) / T;
N = N0 * exp(-lambda * t);

% 5. PLOT
figure;
plot(t, N, 'LineWidth', 2, 'Color', '#0072BD');
grid on;
title(['Radioactive decay of ', upper(strtrim(I))]);
xlabel('Time (years)');
ylabel('Number of nuclei remaining (N)');

% 6. CONTAINMENT VESSEL DESIGN
emission_type = data.EmissionType{idx};

fprintf('\n--- CONTAINMENT VESSEL DESIGN ---\n');
fprintf('Main emission type detected: %s\n', emission_type);

switch upper(strtrim(emission_type))
    case 'ALPHA'
        material = 'Acrylic (PMMA) or Standard Plastic';
        thickness = '2 - 5 mm';
        reason = 'Alpha particles are heavy and easily stopped. Light plastic is sufficient and cost-effective.';
        
    case 'BETA'
        material = 'Aluminum or Thick Plexiglass';
        thickness = '10 - 20 mm';
        reason = 'Low atomic number materials are required to slow down electrons without generating Bremsstrahlung (braking radiation).';
        
    case 'BETA_(BREMSSTRAHLUNG)'
        mu_lead = 0.5; % cm^-1 (Approximate linear attenuation coefficient for Lead)
        x_cm = -log(0.01) / mu_lead;
        material = 'Inner: Aluminum or Thick Plexiglass | Outer: Lead (Pb) or Steel';
        thickness = sprintf('Inner: 10 - 20 mm | Outer: %.2f cm (for 1%% Gamma dose)', x_cm);
        reason = 'Dual-layer required: Inner low-Z stops Beta without Bremsstrahlung; outer high-Z stops Gamma.';
        
    case 'GAMMA'
        material = 'Lead (Pb) or High-Density Stainless Steel';
        mu_lead = 0.5; % cm^-1 (Approximate linear attenuation coefficient for Lead)
        x_cm = -log(0.01) / mu_lead;
        thickness = sprintf('%.2f cm (estimated to reduce dose to 1%%)', x_cm);
        reason = 'Gamma rays are highly penetrating. Maximum electron density is required to attenuate the photons.';
        
    otherwise
        material = 'Unknown';
        thickness = 'N/A';
        reason = 'Radiation type is not defined for this isotope in the database.';
end

% Display containment results
fprintf('Recommended Material: %s\n', material);
fprintf('Suggested Thickness: %s\n', thickness);
fprintf('Technical Justification: %s\n\n', reason);