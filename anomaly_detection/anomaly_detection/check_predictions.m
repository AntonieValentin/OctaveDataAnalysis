
function [false_pozitives, false_negatives, true_pozitives] = check_predictions(predictions, truths)
    n = size(predictions,1);
    false_pozitives = 0;
    false_negatives = 0;
    true_pozitives = 0;
    for i = 1 : n
      if (predictions(i) == 1 && truths(i) == 1)
        true_pozitives++;
      elseif (predictions(i) == 1 && truths(i) == 0)
        false_pozitives++;
      elseif (predictions(i) == 0 && truths(i) == 1)
        false_negatives++;
     end
    endfor
    #folosind un for, compar valorile din predictions si truths
    #daca ambele valorile sunt egale cu 1, incrementez true_pozitives
    #daca predictions(i) este 1 si truths(i) este 0, incrementez false_pozitives
    #daca predictions(i) este 0 si truths(i) este 1, incrementez false_negatives
endfunction
