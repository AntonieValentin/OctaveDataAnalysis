function retval = stochastic_matrix(k_secv_corpus, corpus_words, words_set, k_secv_set, k)
    dict = struct();
    for i = 1 : length(words_set)
        dict.(words_set{i}) = i;
    end
    dict2 = struct();
    for i = 1 : length(k_secv_set)
        dict2.(k_secv_set{i}) = i;
    end
  retval = sparse(length(k_secv_set), length(words_set));
  for i = 1 : length(k_secv_corpus)
  index = dict2.(k_secv_corpus{i});
  index2 = dict.(corpus_words{i + k});
  retval(index,index2)++;
  endfor

  % am facut cu struct, Containers.map este ineficient
end
