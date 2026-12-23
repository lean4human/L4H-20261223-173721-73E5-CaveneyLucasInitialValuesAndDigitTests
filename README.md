# Initial values and digit tests for the Lucas–Collatz map

## Original statement

Let $L_0=2$, $L_1=1$ and $L_{i+2}=L_{i+1}+L_i$. Write a positive integer $n$ as a sum of Lucas numbers by repeatedly subtracting the largest Lucas number at most the remainder. Its word $w(n)$ has a one in each chosen position $i$, counted from zero at the right, and zeros elsewhere, with no leading zeros. Thus $w(1)=10$ and $w(2)=1$.

If $w(n)$ ends in zero and deleting that last zero gives the greedy word $w(m)$ of a positive integer $m$, put $F(n)=m$. In every other case put $F(n)=2n$.

The list $F(1),\ldots,F(69)$ is

$(2,4,1,3,10,12,4,6,18,5,7,9)$

$(26,8,10,32,34,11,13,40,12,14,46,48)$

$(15,17,54,16,18,20,62,19,21,68,70,22)$

$(24,76,23,25,27,84,26,28,90,92,29,31)$

$(98,30,32,104,106,33,35,112,34,36,38,120)$

$(37,39,126,128,40,42,134,41,43)$

The following eight tests specify which rule applies.

Removing the final zero from $w(1)=10$ gives $w(2)=1$, so $F(1)=2$. For $w(2)=1$, the last digit is one, so $F(2)=4$ by doubling. For $w(5)=1010$, the shortened word is invalid, so $F(5)=10$ by doubling. Removing the final zero from $w(12)=100010$ gives $w(9)=10001$, so $F(12)=9$. Removing the final zero from $w(14)=100100$ gives $w(8)=10010$, so $F(14)=8$. For $w(16)=101010$, the shortened word is invalid, so $F(16)=32$ by doubling. Removing the final zero from $w(19)=1000010$ gives $w(13)=100001$, so $F(19)=13$. For $w(23)=1001010$, the shortened word is invalid, so $F(23)=46$ by doubling.

## Source or original work

Geoffrey Caveney gives the list and eight examples in A399721. His definitions of the two classes are A399305 and A399306. The greedy convention follows Casey Mongoven’s A130310. Amiram Eldar supplied its extended table.

## Definitions and assumptions

The word uses Lucas weights. A final zero may be removed only when the shortened word is itself the greedy representation of its value.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Four cycles of the Lucas–Collatz map

https://raw.githubusercontent.com/oeis/oeisdata/9b59c758280f870fb681f548fc4827e5ee2fc91c/seq/A399/A399721.seq

Paper 6b2b8b9a48baa47a9b8b3ee7 / 7 / root

SHA-256: 119f394d399378182e906ad2c3244ce48d1c844d052dfc0749b2a0b8d88907a9

Geoffrey Caveney, OEIS A399721, revision six, lines two to five and seven to fourteen. Initial values and eight examples of the step rule.

%S A399721 2,4,1,3,10,12,4,6,18,5,7,9,26,8,10,32,34,11,13,40,12,14,46,48,15,17,
%T A399721 54,16,18,20,62,19,21,68,70,22,24,76,23,25,27,84,26,28,90,92,29,31,98,
%U A399721 30,32,104,106,33,35,112,34,36,38,120,37,39,126,128,40,42,134,41,43
%N A399721 The map of the "Lucas-Collatz" function: if n is Lucas-odd (A399306), then a(n)=2*n; if n is Lucas-even (A399305), then a(n) is the integer whose minimal Lucas representation (A130310) results from removing the final 0 of A130310(n).
%C A399721 Conjecture: Under repeated iteration of this function, the orbit of every positive integer that is not a multiple of 5 reaches either the cycle 2, 4, 3, 1, 2 or the long cycle of 23 (A399307), and the orbit of every positive multiple of 5 reaches either the cycle 5, 10, 5 or the long cycle of 70 (A399308).
%e A399721 a(1) = 2 since 1 is Lucas-even and removing the final 0 of A130310(1) = 10 results in A130310(2) = 1.
%e A399721 a(2) = 4 = 2*2 since 2 is Lucas-odd because A130310(2) = 1 does not end in a 0.
%e A399721 a(5) = 10 = 2*5 since 5 is Lucas-odd because removing the final 0 of A130310(5) = 1010 does not result in a valid minimal Lucas representation of another integer.
%e A399721 a(12) = 9 since 12 is Lucas-even and removing the final 0 of A130310(12) = 100010 results in A130310(9) = 10001.
%e A399721 a(14) = 8 since 14 is Lucas-even and removing the final 0 of A130310(14) = 100100 results in A130310(8) = 10010.
%e A399721 a(16) = 32 = 2*16 since 16 is Lucas-odd because removing the final 0 of A130310(16) = 101010 does not result in a valid minimal Lucas representation of another integer.
%e A399721 a(19) = 13 since 19 is Lucas-even and removing the final 0 of A130310(19) = 1000010 results in A130310(13) = 100001.
%e A399721 a(23) = 46 = 2*23 since 23 is Lucas-odd because removing the final 0 of A130310(23) = 1001010 does not result in a valid minimal Lucas representation of another integer.
