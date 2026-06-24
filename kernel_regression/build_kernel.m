function [K] = build_kernel (X, f, f_param)
  # Construiti matricea K (matricea kernel-urilor) asa cum este
  # descrisa in enuntul temei pornind de la datele de intrare X
  # Functia de kernel este descrisa de parametrul f si foloseste f_param
  # ca al 3-lea parametru
  n = size(X, 1);
  for i = 1 : n
    for j=1 : n
      if (i <= j)
      K(i, j) = f(X(i, :), X(j, :), f_param);
      elseif (i > j)
      K(i, j) = f(X(j, :), X(i, :), f_param);
      end
    endfor
  endfor
  % construiesc matricea de kernel-uri
endfunction
