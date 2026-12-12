% DECAYS V2 isotope not found in the platform,
clc
clear all
close all

% DATA TABLE
try
    datos = readtable('isotopos.csv');
catch
    error('isotope not found in the data base.');
end

I = input('enter the name of the isotope:', 's');

indice = strcmpi(datos.Nombre, I);

if any(indice)
    % Extrae los datos del archivo CSV
    A = datos.Masa_g_mol(indice);
    T = datos.T_medio_anos(indice);
    fprintf('Isotope found! Mass: %.2f g/mol | Half life: %.4f years\n', A, T);
    
    % Data
    m = input('Enter the released mass of the isotope: ');
    t_max = input('Enter the maximum time of simulation: ');
    
    % Calcs
    NA = 6.022e23;
    N0 = (m / A) * NA;
    
    t = linspace(0, t_max, 1000); 
    lambda = log(2) / T;          
    N = N0 * exp(-lambda * t);    
    
    % 6. PLOT
    figure;
    plot(t, N, 'LineWidth', 2, 'Color', '#0072BD');
    grid on;
    title(['Radioactive decay of ', upper(I)]);
    xlabel('Time (years)');
    ylabel('Number of nuclei remaining (N)');
    
else
    % ERROR
    disp('ERROR: Isotope not found in the data base.');
    disp('Isotopes available:');
    disp(datos.Nombre);
end

% 6. CONTAINMENT VESSEL DESIGN
    % Assuming the 'Emission' column contains 'Alpha', 'Beta', or 'Gamma'
    emission_type = datos.emission_type{indice};
    
    fprintf('\n--- CONTAINMENT VESSEL DESIGN ---\n');
    fprintf('Main emission type detected: %s\n', emission_type);
    
    % Logic for selecting shielding material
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
           % Calculate lead thickness
        mu_lead = 0.5; % cm^-1 (Approximate linear attenuation coefficient for Lead)
        x_cm = -log(0.01) / mu_lead; 
        
        % Combine both layers into the standard variables
        material = 'Inner: Aluminum or Thick Plexiglass | Outer: Lead (Pb) or Steel';
        thickness = sprintf('Inner: 10 - 20 mm | Outer: %.2f cm (for 1%% Gamma dose)', x_cm);
        reason = 'Dual-layer required: Inner low-Z stops Beta without Bremsstrahlung; outer high-Z stops Gamma.';
        case 'GAMMA'
            material = 'Lead (Pb) or High-Density Stainless Steel';
            % Example calculation using the Beer-Lambert Attenuation Law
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
    