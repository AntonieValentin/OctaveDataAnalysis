function [X_train, y_train, X_pred, y_pred] = split_dataset (X, y, percentage)
  # TO DO: împarte setul de date în 2 seturi:
  # un set de training si un set de test,
  # ambele reprezentate printr-o matrice de features un vector de clase
  # percentage este un parametru considerat intre 0 si 1

  # Fiecare linie a matricii X reprezinta x^{(i)} si fiecare element de pe
  # linia coloanei y reprezinta y^{(i)}
  val1 = round(percentage .* size(X, 1));
  val2 = round((1 - percentage) .* size(X, 1));
  X_train = X(1 : val1, :);
  y_train = y(1  :val1 ,:);
  X_pred = X((size(X, 1) - val2 + 1) : size(X, 1), :);
  y_pred = y((size(y, 1) - val2 + 1 ): size(y, 1), :);
  % construiesc, dupa restrictiile date, setul de date pe care va fi antrenat modelul, respectiv setul de puncte a caror valoare o am de prezis

endfunction
