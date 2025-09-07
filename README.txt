# Family Tree in Prolog

This project implements a **family tree program** in SWI-Prolog.  
It models relationships between family members using facts and rules, and supports queries for **parent, child, sibling, grandparent, cousin, and descendant** relationships.

---

## Features
- **Basic Facts**:  
  - `parent/2`, `male/1`, `female/1`
- **Derived Relationships**:  
  - `child/2` â€“ inverse of parent  
  - `sibling/2`, `brother/2`, `sister/2`  
  - `grandparent/2` â€“ recursive using `nth_ancestor/3`  
  - `cousin/2` â€“ parents are siblings  
  - `descendant/2` and `all_descendants/2` â€“ recursive descendants  
- **Recursive Logic**:  
  - `nth_ancestor/3` generalizes ancestry  
  - `descendant/2` finds all descendants across generations  
  - `all_descendants/2` returns a list of unique descendants  

---

## Files
- `family_tree.pl` â€“ Prolog facts and rules  
- `sample_queries.txt` â€“ Example queries with expected results  
- `report.txt` â€“ Brief APA 7 report on implementation  
- `README.md` â€“ This documentation  

---

## Usage

### 1. Run Prolog
Navigate to the folder containing `family_tree.pl`:
```bash
cd path/to/family_tree_assignment
swipl
```

### 2. Load the file
```prolog
?- [family_tree].
```

### 3. Try Queries
```prolog
?- child(C, john).
?- sibling(bob, S).
?- grandparent(john, G).
?- cousin(emma, grace).
?- all_descendants(john, L).
```

---

## Example Queries & Expected Output
```prolog
?- child(C, john).
C = bob ;
C = carol.

?- sibling(bob, S).
S = carol.

?- grandparent(john, G).
G = emma ;
G = frank ;
G = grace.

?- cousin(emma, grace).
true.

?- all_descendants(john, L).
L = [bob, carol, emma, frank, grace].
```

---

## Requirements
- SWI-Prolog (https://www.swi-prolog.org/)

---

## References
- Bratko, I. (2012). *Prolog Programming for Artificial Intelligence* (4th ed.). Addison-Wesley.  
- SWI-Prolog Documentation. (n.d.). Retrieved from https://www.swi-prolog.org/pldoc/  
- Clocksin, W. F., & Mellish, C. S. (2003). *Programming in Prolog* (5th ed.). Springer.  


