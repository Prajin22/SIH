function displayResults(crop_health, soil_condition, pest_risks, report)
%% Display Analysis Results
% Displays comprehensive results from agricultural monitoring analysis

fprintf('\n=== AGRICULTURAL MONITORING RESULTS ===\n\n');

%% Display Executive Summary
fprintf('EXECUTIVE SUMMARY\n');
fprintf('================\n');
fprintf('Report ID: %s\n', report.report_id);
fprintf('Analysis Date: %s\n', datestr(report.timestamp));
fprintf('Overall Assessment: %s (Score: %.2f)\n', ...
    report.executive_summary.overall_assessment.status, ...
    report.executive_summary.overall_assessment.score);
fprintf('Risk Level: %s\n', report.executive_summary.risk_assessment.level);
fprintf('\n');

%% Display Key Findings
fprintf('KEY FINDINGS\n');
fprintf('============\n');
for i = 1:length(report.executive_summary.key_findings)
    fprintf('• %s\n', report.executive_summary.key_findings{i});
end
fprintf('\n');

%% Display Priority Actions
fprintf('PRIORITY ACTIONS\n');
fprintf('================\n');
for i = 1:length(report.executive_summary.priority_actions)
    fprintf('• %s\n', report.executive_summary.priority_actions{i});
end
fprintf('\n');

%% Display Crop Health Results
fprintf('CROP HEALTH ANALYSIS\n');
fprintf('====================\n');
fprintf('Overall Health: %s (Score: %.2f)\n', ...
    crop_health.overall_health.status, crop_health.overall_health.score);
fprintf('Confidence: %.2f\n', crop_health.overall_health.confidence);
fprintf('\n');

fprintf('Vegetation Indices:\n');
fprintf('  NDVI: %.3f (%s)\n', crop_health.ndvi_analysis.mean, crop_health.ndvi_analysis.health_status);
fprintf('  GNDVI: %.3f (%s)\n', crop_health.gndvi_analysis.mean, crop_health.gndvi_analysis.health_status);
fprintf('  NDRE: %.3f (%s)\n', crop_health.ndre_analysis.mean, crop_health.ndre_analysis.health_status);
fprintf('  SAVI: %.3f (%s)\n', crop_health.savi_analysis.mean, crop_health.savi_analysis.health_status);
fprintf('  EVI: %.3f (%s)\n', crop_health.evi_analysis.mean, crop_health.evi_analysis.health_status);
fprintf('\n');

fprintf('Health Distribution:\n');
fprintf('  Healthy: %.1f%%\n', crop_health.ndvi_analysis.healthy_percentage);
fprintf('  Stressed: %.1f%%\n', crop_health.ndvi_analysis.stressed_percentage);
fprintf('  Unhealthy: %.1f%%\n', crop_health.ndvi_analysis.unhealthy_percentage);
fprintf('\n');

fprintf('Stress Patterns:\n');
fprintf('  Water Stress: %.1f%%\n', crop_health.stress_patterns.water_stress_percentage);
fprintf('  Nutrient Stress: %.1f%%\n', crop_health.stress_patterns.nutrient_stress_percentage);
fprintf('  Chlorophyll Stress: %.1f%%\n', crop_health.stress_patterns.chlorophyll_stress_percentage);
fprintf('  Overall Stress: %.1f%%\n', crop_health.stress_patterns.overall_stress_percentage);
fprintf('\n');

%% Display Soil Condition Results
fprintf('SOIL CONDITION ANALYSIS\n');
fprintf('=======================\n');
fprintf('Overall Health: %s (Score: %.2f)\n', ...
    soil_condition.health_assessment.status, soil_condition.health_assessment.overall_score);
fprintf('\n');

fprintf('Soil Parameters:\n');
fprintf('  Moisture: %.3f (%s)\n', ...
    soil_condition.moisture_analysis.sensor_moisture_mean, ...
    soil_condition.moisture_analysis.moisture_classification.level);
fprintf('  Temperature: %.1f°C (%s)\n', ...
    soil_condition.temperature_analysis.mean_temperature, ...
    soil_condition.temperature_analysis.temperature_classification.level);
fprintf('  pH: %.2f (%s)\n', ...
    soil_condition.ph_analysis.mean_ph, ...
    soil_condition.ph_analysis.ph_classification.level);
fprintf('  EC: %.2f dS/m (%s)\n', ...
    soil_condition.ec_analysis.mean_ec, ...
    soil_condition.ec_analysis.ec_classification.level);
fprintf('\n');

fprintf('Soil Type Analysis:\n');
fprintf('  Dominant Type: %s\n', soil_condition.soil_type_analysis.dominant_type);
fprintf('  Clay: %.1f%%\n', soil_condition.soil_type_analysis.percentage_clay);
fprintf('  Silt: %.1f%%\n', soil_condition.soil_type_analysis.percentage_silt);
fprintf('  Sand: %.1f%%\n', soil_condition.soil_type_analysis.percentage_sand);
fprintf('  Loam: %.1f%%\n', soil_condition.soil_type_analysis.percentage_loam);
fprintf('  Organic: %.1f%%\n', soil_condition.soil_type_analysis.percentage_organic);
fprintf('\n');

fprintf('Quality Index: %.2f (%s)\n', ...
    soil_condition.quality_index.value, soil_condition.quality_index.level);
fprintf('\n');

%% Display Pest Risk Results
fprintf('PEST RISK ANALYSIS\n');
fprintf('==================\n');
fprintf('Overall Risk: %s (Score: %.2f)\n', ...
    pest_risks.overall_risk.level, pest_risks.overall_risk.score);
fprintf('Confidence: %.2f\n', pest_risks.overall_risk.confidence);
fprintf('\n');

fprintf('Environmental Risk Factors:\n');
fprintf('  Temperature Risk: %.2f (%s)\n', ...
    pest_risks.environmental_analysis.temperature_analysis.risk_level, ...
    pest_risks.environmental_analysis.temperature_analysis.status);
fprintf('  Humidity Risk: %.2f (%s)\n', ...
    pest_risks.environmental_analysis.humidity_analysis.risk_level, ...
    pest_risks.environmental_analysis.humidity_analysis.status);
fprintf('  Moisture Risk: %.2f (%s)\n', ...
    pest_risks.environmental_analysis.moisture_analysis.risk_level, ...
    pest_risks.environmental_analysis.moisture_analysis.status);
fprintf('  Light Risk: %.2f (%s)\n', ...
    pest_risks.environmental_analysis.light_analysis.risk_level, ...
    pest_risks.environmental_analysis.light_analysis.status);
fprintf('\n');

fprintf('Specific Pest Risks:\n');
pest_types = {'aphids', 'whiteflies', 'thrips', 'spider_mites', 'caterpillars'};
for i = 1:length(pest_types)
    pest_type = pest_types{i};
    field_name = lower(strrep(pest_type, ' ', '_'));
    if isfield(pest_risks.pest_detection, field_name)
        pest_info = pest_risks.pest_detection.(field_name);
        fprintf('  %s: %.2f (%s)\n', ...
            pest_info.type, pest_info.risk_score, pest_info.status);
    end
end
fprintf('\n');

fprintf('Pest Presence: %s\n', pest_risks.pest_detection.overall_pest_presence.status);
fprintf('High Risk Pests: %d\n', pest_risks.pest_detection.overall_pest_presence.high_risk_pests);
fprintf('\n');

%% Display Recommendations
fprintf('RECOMMENDATIONS\n');
fprintf('===============\n');

fprintf('Crop Health Recommendations:\n');
for i = 1:length(report.recommendations_section.crop_health)
    fprintf('• %s\n', report.recommendations_section.crop_health{i});
end
fprintf('\n');

fprintf('Soil Condition Recommendations:\n');
for i = 1:length(report.recommendations_section.soil_condition)
    fprintf('• %s\n', report.recommendations_section.soil_condition{i});
end
fprintf('\n');

fprintf('Pest Management Recommendations:\n');
for i = 1:length(report.recommendations_section.pest_management)
    fprintf('• %s\n', report.recommendations_section.pest_management{i});
end
fprintf('\n');

fprintf('Integrated Recommendations:\n');
for i = 1:length(report.recommendations_section.integrated)
    fprintf('• %s\n', report.recommendations_section.integrated{i});
end
fprintf('\n');

%% Display Technical Summary
fprintf('TECHNICAL SUMMARY\n');
fprintf('=================\n');
fprintf('Analysis Confidence: %.2f\n', report.summary.key_metrics.overall_assessment_score);
fprintf('Data Quality: %s\n', report.summary.completeness.data_quality);
fprintf('Sections Completed: %d\n', report.summary.completeness.sections_completed);
fprintf('\n');

%% Create Visualization Figures
createVisualizationFigures(crop_health, soil_condition, pest_risks);

fprintf('=== END OF RESULTS ===\n\n');

end

function createVisualizationFigures(crop_health, soil_condition, pest_risks)
%% Create Visualization Figures

% Create figure for crop health visualization
figure('Name', 'Crop Health Analysis', 'Position', [100, 100, 1200, 800]);

% Subplot 1: Health Map
subplot(2, 3, 1);
imagesc(crop_health.health_map.data);
colormap(gca, [1 0 0; 1 1 0; 0 1 0]); % Red, Yellow, Green
colorbar('Ticks', [1, 2, 3], 'TickLabels', {'Unhealthy', 'Stressed', 'Healthy'});
title('Crop Health Map');
axis equal tight;

% Subplot 2: Vegetation Indices
subplot(2, 3, 2);
indices = {'NDVI', 'GNDVI', 'NDRE', 'SAVI', 'EVI'};
values = [
    crop_health.ndvi_analysis.mean,
    crop_health.gndvi_analysis.mean,
    crop_health.ndre_analysis.mean,
    crop_health.savi_analysis.mean,
    crop_health.evi_analysis.mean
];
bar(values);
set(gca, 'XTickLabel', indices);
title('Vegetation Indices');
ylabel('Index Value');
grid on;

% Subplot 3: Health Distribution
subplot(2, 3, 3);
health_data = [
    crop_health.ndvi_analysis.healthy_percentage,
    crop_health.ndvi_analysis.stressed_percentage,
    crop_health.ndvi_analysis.unhealthy_percentage
];
pie(health_data, {'Healthy', 'Stressed', 'Unhealthy'});
title('Health Distribution');

% Subplot 4: Stress Patterns
subplot(2, 3, 4);
stress_data = [
    crop_health.stress_patterns.water_stress_percentage,
    crop_health.stress_patterns.nutrient_stress_percentage,
    crop_health.stress_patterns.chlorophyll_stress_percentage
];
bar(stress_data);
set(gca, 'XTickLabel', {'Water', 'Nutrient', 'Chlorophyll'});
title('Stress Patterns');
ylabel('Percentage (%)');
grid on;

% Subplot 5: Overall Health Score
subplot(2, 3, 5);
health_score = crop_health.overall_health.score;
bar(health_score);
ylim([0, 1]);
title('Overall Health Score');
ylabel('Score');
grid on;

% Subplot 6: Health Status
subplot(2, 3, 6);
text(0.5, 0.5, crop_health.overall_health.status, ...
    'HorizontalAlignment', 'center', 'FontSize', 16, 'FontWeight', 'bold');
title('Health Status');
axis off;

% Create figure for soil condition visualization
figure('Name', 'Soil Condition Analysis', 'Position', [200, 200, 1200, 800]);

% Subplot 1: Soil Condition Map
subplot(2, 3, 1);
imagesc(soil_condition.condition_map.data);
colormap(gca, [1 0 0; 1 1 0; 0 1 0]); % Red, Yellow, Green
colorbar('Ticks', [1, 2, 3], 'TickLabels', {'Poor', 'Good', 'Excellent'});
title('Soil Condition Map');
axis equal tight;

% Subplot 2: Soil Parameters
subplot(2, 3, 2);
params = {'Moisture', 'Temperature', 'pH', 'EC'};
scores = [
    soil_condition.moisture_analysis.moisture_classification.score,
    soil_condition.temperature_analysis.temperature_classification.score,
    soil_condition.ph_analysis.ph_classification.score,
    soil_condition.ec_analysis.ec_classification.score
];
bar(scores);
set(gca, 'XTickLabel', params);
title('Soil Parameter Scores');
ylabel('Score');
ylim([0, 1]);
grid on;

% Subplot 3: Soil Type Distribution
subplot(2, 3, 3);
soil_types = {'Clay', 'Silt', 'Sand', 'Loam', 'Organic'};
soil_percentages = [
    soil_condition.soil_type_analysis.percentage_clay,
    soil_condition.soil_type_analysis.percentage_silt,
    soil_condition.soil_type_analysis.percentage_sand,
    soil_condition.soil_type_analysis.percentage_loam,
    soil_condition.soil_type_analysis.percentage_organic
];
pie(soil_percentages, soil_types);
title('Soil Type Distribution');

% Subplot 4: Quality Index
subplot(2, 3, 4);
quality_score = soil_condition.quality_index.value;
bar(quality_score);
ylim([0, 1]);
title('Soil Quality Index');
ylabel('Score');
grid on;

% Subplot 5: Parameter Values
subplot(2, 3, 5);
param_values = [
    soil_condition.moisture_analysis.sensor_moisture_mean,
    soil_condition.temperature_analysis.mean_temperature / 100, % Normalize
    soil_condition.ph_analysis.mean_ph / 10, % Normalize
    soil_condition.ec_analysis.mean_ec / 5 % Normalize
];
bar(param_values);
set(gca, 'XTickLabel', {'Moisture', 'Temp', 'pH', 'EC'});
title('Parameter Values (Normalized)');
ylabel('Normalized Value');
grid on;

% Subplot 6: Soil Status
subplot(2, 3, 6);
text(0.5, 0.5, soil_condition.health_assessment.status, ...
    'HorizontalAlignment', 'center', 'FontSize', 16, 'FontWeight', 'bold');
title('Soil Status');
axis off;

% Create figure for pest risk visualization
figure('Name', 'Pest Risk Analysis', 'Position', [300, 300, 1200, 800]);

% Subplot 1: Risk Map
subplot(2, 3, 1);
imagesc(pest_risks.risk_map.data);
colormap(gca, [0 1 0; 1 1 0; 1 0 0]); % Green, Yellow, Red
colorbar('Ticks', [1, 2, 3], 'TickLabels', {'Low Risk', 'Medium Risk', 'High Risk'});
title('Pest Risk Map');
axis equal tight;

% Subplot 2: Environmental Risk Factors
subplot(2, 3, 2);
env_factors = {'Temperature', 'Humidity', 'Moisture', 'Light'};
env_risks = [
    pest_risks.environmental_analysis.temperature_analysis.risk_level,
    pest_risks.environmental_analysis.humidity_analysis.risk_level,
    pest_risks.environmental_analysis.moisture_analysis.risk_level,
    pest_risks.environmental_analysis.light_analysis.risk_level
];
bar(env_risks);
set(gca, 'XTickLabel', env_factors);
title('Environmental Risk Factors');
ylabel('Risk Level');
ylim([0, 1]);
grid on;

% Subplot 3: Specific Pest Risks
subplot(2, 3, 3);
pest_types = {'Aphids', 'Whiteflies', 'Thrips', 'Mites', 'Caterpillars'};
pest_risks_values = [
    pest_risks.pest_detection.aphids.risk_score,
    pest_risks.pest_detection.whiteflies.risk_score,
    pest_risks.pest_detection.thrips.risk_score,
    pest_risks.pest_detection.spider_mites.risk_score,
    pest_risks.pest_detection.caterpillars.risk_score
];
bar(pest_risks_values);
set(gca, 'XTickLabel', pest_types);
title('Specific Pest Risks');
ylabel('Risk Score');
ylim([0, 1]);
grid on;

% Subplot 4: Overall Risk Score
subplot(2, 3, 4);
overall_risk = pest_risks.overall_risk.score;
bar(overall_risk);
ylim([0, 1]);
title('Overall Risk Score');
ylabel('Score');
grid on;

% Subplot 5: Risk Level Distribution
subplot(2, 3, 5);
risk_levels = {'Low', 'Medium', 'High'};
risk_counts = [0, 0, 0]; % Placeholder - would need actual data
if overall_risk < 0.3
    risk_counts(1) = 1;
elseif overall_risk < 0.6
    risk_counts(2) = 1;
else
    risk_counts(3) = 1;
end
pie(risk_counts, risk_levels);
title('Risk Level Distribution');

% Subplot 6: Risk Status
subplot(2, 3, 6);
text(0.5, 0.5, pest_risks.overall_risk.level, ...
    'HorizontalAlignment', 'center', 'FontSize', 16, 'FontWeight', 'bold');
title('Risk Status');
axis off;

end
