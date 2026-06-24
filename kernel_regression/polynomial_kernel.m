function retval = polynomial_kernel (x, y, d)
  # TO DO: implement polynomial kernel function
  retval = (1 + sum(x .* y)) ^ d;
  % folosesc formula din pdf
endfunction
