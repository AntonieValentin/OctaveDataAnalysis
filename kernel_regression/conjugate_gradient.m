function [x] = conjugate_gradient (A, b, x0, tol, max_iter)
  # Implementati algoritmul pentru metoda gradientului conjugat
  r = b - A * x0;
  v = r;
  x = x0;
  tolsquared = tol ^ 2;
  k = 1;
  vali = r' * r;
  while (k <= max_iter) && norm(r)^2 > tolsquared
    t = (r' * r) / (v' * A * v);
    x = x + t * v;
    raux = r;
    r = r - t * A * v;
    s = (r' * r) / (raux' * raux);
    v = r + s * v;
    k = k + 1;
  endwhile
  % aflu inversa, folosind metoda gradientului conjugat
endfunction
