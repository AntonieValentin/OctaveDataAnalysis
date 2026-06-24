% Finds the best threshold to use for selecting outliers.
function [best_epsilon best_F1 associated_precision associated_recall] = optimal_threshold(truths, probabilities)
    best_epsilon = 0;
    best_F1 = 0;
    associated_precision = 0;
    associated_recall = 0;
    min = min(probabilities);
    max = max(probabilities);
    epsilon = linspace(min,max,1001);
    % generez 1001 epsilon-uri intre min si max din probabilities
    for i = 1 : size(epsilon,2)
      predictions = (probabilities < epsilon(i));
      [false_pozitives, false_negatives, true_pozitives] = check_predictions(predictions, truths);
      [precision, recall, F1] = metrics(true_pozitives, false_pozitives, false_negatives);
      % pentru fiecare epsilon, vad care contribuie la F1 maxim
      % daca contribuie la F1 maxim, retin epsilon, F1, precision si recall in variabile specifice: best_epsilon, best_F1, associated_precision, associated_recall
      if(F1 > best_F1)
        best_F1 = F1;
        best_epsilon = epsilon(i);
        associated_precision = precision;
        associated_recall = recall;
       end
    endfor
endfunction
