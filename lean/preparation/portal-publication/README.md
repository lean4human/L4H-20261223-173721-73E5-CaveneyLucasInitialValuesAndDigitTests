# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Initial values and digit tests for the Lucas–Collatz map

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
