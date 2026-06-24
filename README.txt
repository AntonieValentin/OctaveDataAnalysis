1 Metoda 1: Detecția anomaliilor

In functia  estimate_gaussian:
*calculez vectorul medie (pe coloane)
*calculez varianta pentru dataset

In functia gaussian_distribution:
*calculez probabilitatea de aparitie al unui element X printre valorile din dataset folosind formula din pdf
In functia check_predictions:
*folosind un for, compar valorile din predictions si truths
*daca ambele valorile sunt egale cu 1, incrementez true_pozitives
*daca predictions(i) este 1 si truths(i) este 0, incrementez false_pozitives
*daca predictions(i) este 0 si truths(i) este 1, incrementez false_negatives

In functia optimal_threshold:
*generez 1001 epsilon-uri intre min si max din probabilities
*pentru fiecare epsilon, vad care contribuie la F1 maxim
*daca contribuie la F1 maxim, retin epsilon, F1, precision si recall in variabile specifice: best_epsilon, best_F1, associated_precision, associated_recall

In functia metrics:
*calculez F1 folosind formula din pdf

2 Metoda 2: Kernel Regression

In functia linear_kernel:
*implementez functia pentru kernelul liniar folosind formula din pdf

In functia polynomial_kernel:
*implementez functia pentru kernelul polynomial folosind formula din pdf

In functia gaussian_kernel:
*implementez functia pentru kernelul gaussian folosind formula din pdf

In functia split_dataset:
*construiesc, dupa restrictiile date, setul de date pe care va fi antrenat modelul, respectiv setul de puncte a caror valoare o am de prezis

In functia build_kernel:
*construiesc matricea de kernel-uri, folosind definitia din pdf

In functia cholesky:
*implemetez factorizarea cholesky, vectorizand pentru a eficientiza

In functia get_lower_inverse:
*aflu inversa cu Gauss-Jordan, pentru o matrice inferior triunghiulara

In functia get_prediction_params:
*aplic formula din pdf pentru a obtine vectorul coloana a, asa cum este descris in enuntul temei

In functia conjugate_gradient:
*aflu inversa, folosind metoda gradientului conjugat

In functia get_prediction_params_iterative:
*gasesc inversa printr-o metdoda iterativa, metoda gradientului conjugat5
*numarul de interatii este 10, iar tol este o valoare f f mica: 0.00000001

In functia eval_value:
*aflu predictia pentru date de intrare x, folosind formula din pdf

3 Metoda 3: Generare de text

In functia distinct_words:
*aflu token-ruile sortate si unice folosind functia unique

In functia k_secv:
*ma folosesc de tehnica "two-pointers": st si dr pentru a afla un cell-array de k-secvente pentru un cell-array unidimensional

In functia distinct_k_secv:
*ma folosesc de functia unique pentru a returna k-secventele sortate si unice

In functia word_idx:
*folosesc containers.Map pentru a returna un dictionar care contine indecsii asociati fiecarui label

In functia k_secv_idx:
*ma folosesc de containers.map pentru a intoarce un dictionar care contine indecsii asociati fiecarui feature (k-secventa)

In functia stochastic_matrix :
*am facut cu struct, Containers.map este ineficient



