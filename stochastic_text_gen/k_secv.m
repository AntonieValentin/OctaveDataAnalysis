function B = k_secv (A, k)
  % given an array [a b a b c] and k=2
  % should return [ab ba ab bc]
  % HINT: use strjoin
  st = 1;
  dr = k;
  j = 0;
  n = size(A, 1);
  while (dr < n)
    j++;
    B{j, 1} = strjoin(A(st : dr));
    st++;
    dr++;
  endwhile
  % ma folosesc de tehnica "two-pointers": st si dr pentru a afla un cell-array de k-secvente pentru un cell-array unidimensional
endfunction
