function [L] = cholesky (A)
    # TO DO: realizati descompunerea cholesky pentru o matrice
    # positiv definita
    n = size(A, 1);
    for i = 1: n
      for j = 1 : (i - 1)
        suma = 0;
        if(j > 1)
        suma = sum(L(i, 1 : (j - 1)) .* L(j, 1 : (j - 1)));
        end
        L(i,j) = (A(i, j) .- suma) ./ L(j, j);
      endfor
      suma = 0;
      if (i > 1)
      suma = sum(L(i, 1: (i - 1)) .* L(i, 1 : (i - 1)));
      end
      L(i,i) = sqrt(A(i, i) .- suma);
    endfor
    % implemetez factorizarea cholesky, vectorizand pentru a eficientiza
endfunction
