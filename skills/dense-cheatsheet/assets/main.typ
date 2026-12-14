#import "sheet.typ": sheet, side, topic, worked, fork, flow
#set document(title: "Counting and probability")

#let front = side(
  [COUNTING   /   Discrete mathematics], [01   Arrangements · 02   Selections · 03   Repetition and allocation],
  [
    #topic("Q1a", [Identify one outcome], hint: [start here])

    *Write down one outcome.* Let n be the number of choices and r the number of positions.

    #fork([Does swapping two entries change the result?],
      [Yes], [Order matters], [No], [Ignore order])

    If a choice can fill more than one position, use the last column below.

    #table(columns: (auto, 1fr, 1fr),
      [Order], [No repeats], [Repeats allowed],
      [Matters], [n!/(n−r)!], [$n^r$],
      [Ignored], [C(n,r)], [C(n+r−1,r)],
    )

    #worked[Five finalists. Award three medals in 5×4×3=60 ways. Choose three delegates in 60/3!=10 ways. The same people can win six different assignments of the medals.]

    *Multiply* choices for successive steps. *Add* counts for mutually exclusive cases. When a later step has different counts depending on the first choice, split the cases first.

    #topic("Q1b", [Fill positions], hint: [permutations])

    $P(n,r) = (n!)/((n-r)!)$ for 0≤r≤n. Cancel the common tail. Use 0!=1. If r>n and no repeats are allowed, there are zero arrangements.

    #worked[Four-digit numbers from 0 to 9 without repeats. The leading digit has 9 choices. Zero is now available. The other positions have 9, 8 and 7 choices. Total 9×9×8×7=4,536.]

    *Fixed positions.* Reserve them before counting the free ones. If two named people must sit at the ends of a row of seven, assign the ends in 2 ways and arrange the other five in 5! ways. Total 240.

    #topic("Q1c", [Together or apart?], hint: [blocks])

    *Together.* Treat the required group as one object. Multiply the number of arrangements of the resulting objects by the internal orders of the group.

    #worked[Seat six people with A and B adjacent. Arrange five objects and choose AB or BA. Total 5!×2=240. For A and B apart, subtract from 6! to obtain 480.]

    *Several people separated.* Arrange the others first. Include a gap at each end. Choose distinct gaps for the separated people, then permute those people.

    #worked[Seat three named guests so no two sit together among four others. There are five gaps. Count 4!×C(5,3)×3!=1,440.]

    #topic("Q1d", [Round tables], hint: [rotations])

    For n distinct people, fix one seat as the reference and arrange the rest in (n−1)! ways. If seats carry numbers, use n!. For n≥3, divide by 2 again only when the two mirror images count as the same outcome.

    #worked[Six around a table give 5!=120. For A next to B, fix A and give B either neighboring seat. Arrange the other four in 4! ways, giving 48. Check 48/120=2/5, the fraction of B’s seats adjacent to A.]
  ],
  [
    #topic("Q2a", [Choose a group], hint: [subsets])

    *C(n,r)* counts subsets of r distinct objects from n. The r! possible orders of each subset all represent one outcome. Divide n!/(n−r)! by r!. Use C(n,0)=C(n,n)=1 and C(n,r)=0 outside 0≤r≤n.

    *Choose the smaller side.* C(n,r)=C(n,n−r). Every selected group determines the omitted group.

    #worked[Choose 8 of 10. It is quicker to omit 2. Compute C(10,2)=10×9/2=45. If one named member must serve, choose 7 of the remaining 9, giving 36.]

    #table(columns: (auto, 1fr, 1fr, 1fr, 1fr),
      [n], [C(n,0)], [C(n,1)], [C(n,2)], [C(n,3)],
      [4], [1], [4], [6], [4],
      [5], [1], [5], [10], [10],
      [6], [1], [6], [15], [20],
      [7], [1], [7], [21], [35],
      [8], [1], [8], [28], [56],
    )

    *Pascal rule.* Add the two entries above a cell. C(8,3)=C(7,2)+C(7,3)=21+35=56.

    #topic("Q2b", [Meet a quota], hint: [case split])

    To choose r from two disjoint groups of sizes a and b with exactly k from the first, multiply C(a,k) by C(b,r−k). Sum over allowed k. Its lowest possible value is max(0,r−b) and its highest is min(a,r).

    #worked[Choose four from five juniors and three seniors. Exactly two seniors gives C(3,2)C(5,2)=30. At least two also allows three seniors. Add C(3,3)C(5,1)=5 to get 35.]

    *At least one.* Subtract the case with none from the total. For the same four-person group, at least one senior gives C(8,4)−C(5,4)=70−5=65.

    #topic("Q2c", [Assign roles], hint: [teams])

    *Choose, then assign.* Pick four people from ten, then name a chair and a secretary from the team.

    #flow([Team \ $binom(10,4)$], [Chair \ 4 choices], [Secretary \ 3 choices])

    #worked[210×4×3=2,520. Check by choosing the officers first and then two ordinary members. 10×9×C(8,2)=2,520.]

    *Split into teams.* With eight people, two named teams of four give C(8,4)=70. Two unnamed teams of four give 35 because exchanging the groups changes no membership. Groups of different sizes are distinguishable by size.

    #topic("Q2d", [Grid paths], hint: [binomial])

    A shortest grid path with r right and u up moves is determined by the r positions of the right moves. Count C(r+u,r). For a required checkpoint, multiply the counts for the two legs.

    #worked[From (0,0) to (4,3) there are C(7,4)=35 paths. Through (2,1) there are C(3,2)C(4,2)=18. Avoiding it leaves 17.]

    *Binomial expansion.* The coefficient of $x^r$ in $(a+b x)^n$ is C(n,r) $a^(n-r) b^r$. For x² in (2+3x)⁴, choose two factors supplying x. Compute 6×2²×3²=216.
  ],
  [
    #topic("Q3a", [Repeat a choice], hint: [sequences])

    *Ordered positions.* With n options at each of r steps, the number of sequences is $n^r$. If options vary by position, multiply the corresponding counts.

    #worked[Three draws from five colors with replacement give 5³=125 sequences. Exactly two colors appear in C(5,2)×(2³−2)=60 sequences. Check 5 all equal + 60 using two + 60 all different = 125.]

    *Repeated letters.* If identical objects occur in groups of sizes a,b,c totaling n, divide n! by a!b!c!. Each permutation within one group is invisible.

    #worked[In BANANA the counts are 3 A, 2 N and 1 B. Total 6!/(3!2!)=60. Starting with A leaves 5!/(2!2!)=30.]

    #topic("Q3b", [Identical items], hint: [bars])

    Let $x_1 + dots + x_k = m$. Here k labeled recipients divide m identical items. Write m stars with k−1 bars to separate groups. Choose the bar positions among m+k−1 slots. Adjacent bars mean an empty group.

    #table(columns: (auto, 1fr, 1fr),
      [Constraint], [Transform], [Count],
      [xᵢ≥0], [Use m items], [C(m+k−1,k−1)],
      [xᵢ≥1], [Reserve k], [C(m−1,k−1)],
      [xᵢ≥aᵢ], [Reserve A], [C(t+k−1,t)],
    )

    Here A is the sum of the minima and t=m−A. If the required minimum exceeds m, return zero. Choosing r items from n types with repetition counts the type totals. Substitute m=r and k=n.

    #worked[Give eight identical tokens to three players. Allow zero to get C(10,2)=45. Give each at least one to get C(7,2)=21. Require minima 2,1,0 to leave five free tokens, giving C(7,2)=21.]

    #topic("Q3c", [Upper bounds], hint: [subtract])

    *One cap.* For x₁≤b, subtract the allocations with x₁≥b+1 by reserving b+1 items there. For several caps add back any double-subtracted intersections.

    #worked[Eight tokens, three players, at most four each. Start with 45. For each violator reserve five tokens, leaving C(5,2)=10 allocations. Two violations need ten tokens, so there is no overlap. Answer 45−3×10=15.]

    #topic("Q3d", [Distinct items], hint: [functions])

    *m distinct objects, k labeled boxes.* Each object chooses a box, so $k^m$ functions are possible. For all boxes used, subtract choices missing a box, add those missing two, and continue with alternating signs.

    #worked[Assign four different tasks to three people so everyone works. Count 3⁴−3×2⁴+3×1⁴=36. Check by choosing the person with two tasks, choosing their pair, and assigning the rest. 3×C(4,2)×2=36.]
  ],
)

#let back = side(
  [PROBABILITY   /   Discrete mathematics], [04   Events · 05   Conditioning · 06   Repeated trials],
  [
    #topic("Q4a", [Sample space], hint: [outcomes])

    *Count equally likely outcomes.* Divide the favorable count by the total only if each elementary outcome has the same chance. For unequal probabilities, add the weights of favorable outcomes.

    #worked[Two fair independent dice give 36 equally likely ordered pairs. Sum 7 has six pairs, so P(sum 7)=6/36. Sum 2 has one pair, so P(sum 2)=1/36. The eleven possible sums have different probabilities.]

    *Read the event words.* Aᶜ means A does not occur. A∩B means both occur. A∪B includes either event or both. “Exactly one” excludes the overlap.

    #table(columns: (auto, 1fr),
      [Event], [Probability],
      [Neither], [1−P(A∪B)],
      [A only], [P(A)−P(A∩B)],
      [At least one], [P(A)+P(B)−P(A∩B)],
      [Exactly one], [P(A)+P(B)−2P(A∩B)],
    )

    #topic("Q4b", [Fill a two-way table], hint: [overlap])

    Start in the intersection. Subtract it from each event total to fill the two exclusive cells. Subtract the three occupied cells from the grand total to obtain neither.

    #worked[Of 100 readers, 55 read fiction F, 40 read history H and 15 read both. Fiction only is 40. History only is 25. The union contains 80, leaving 20 in neither.]

    #table(columns: (auto, 1fr, 1fr, 1fr),
      [Readers], [H], [No H], [Total],
      [F], [15], [40], [55],
      [No F], [25], [20], [45],
      [Total], [40], [60], [100],
    )

    *Read the denominator.* Pick a reader at random. P(F∩H)=15/100. Among history readers, P(F given H)=15/40. Among fiction readers, P(H given F)=15/55. All three answers use the same cell.

    #topic("Q4c", [Check the overlap], hint: [bounds])

    The intersection cannot exceed the smaller marginal probability. Since the union cannot exceed 1, the intersection must be at least P(A)+P(B)−1, and always at least zero.

    #worked[Given P(A)=0.7 and P(B)=0.6, the overlap must lie from 0.3 to 0.6. A proposed overlap of 0.2 would make the union 1.1, which is impossible.]

    #topic("Q4d", [Three events], hint: [inclusion])

    Add the three individual probabilities. Subtract each pairwise intersection once, then add the triple intersection once. A member in all three was counted three times and subtracted three times.

    #worked[Three clubs have 20, 18 and 15 members. Pairwise overlaps are 6, 5 and 4, including the two in all three. Membership in any club totals 20+18+15−6−5−4+2=40.]
  ],
  [
    #topic("Q5a", [Restrict the set], hint: [given B])

    *P(A given B)* equals P(A∩B)/P(B), provided P(B)>0. Draw a circle around outcomes in B. Within that circle, add the weights of outcomes in A and divide by the weight of the circle.

    #worked[A fair die shows an even number. The remaining possibilities are 2, 4 and 6. Two exceed three, so P(above three given even)=2/3. Before observing even, the probability was 3/6.]

    *Reverse the calculation.* Multiply a conditional probability by its condition to get the intersection. P(A∩B)=P(B)P(A given B)=P(A)P(B given A).

    #topic("Q5b", [Test independence], hint: [product])

    A and B are independent exactly when P(A∩B)=P(A)P(B). If P(B)>0, equivalently test whether knowing B leaves P(A) unchanged.

    #table(columns: (auto, 1fr, 1fr),
      [Relation], [Test], [Result],
      [Disjoint], [P(A∩B)=0], [Cannot both occur],
      [Independent], [Joint = product], [Same chance given B],
    )

    *Disjoint events with positive probabilities are dependent.* Learning one happened rules out the other. In the die example, 2/3 differs from 1/2, so the two events are dependent.

    #topic("Q5c", [Tree diagrams], hint: [branches])

    *Multiply down a path, add disjoint paths.* Draw twice from three red and two blue balls without replacement. Each first draw leaves four balls.

    #fork([First draw → possible second draws],
      [Red · 3/5], [R 2/4 · B 2/4],
      [Blue · 2/5], [R 3/4 · B 1/4])

    #worked[Different colors give RB + BR = (3/5)(2/4) + (2/5)(3/4) = 3/5. With replacement the answer becomes 2(3/5)(2/5)=12/25.]

    #topic("Q5d", [Reverse the condition], hint: [Bayes])

    *Find a source given an observation.* For each possible source multiply its prior probability by its probability of producing the observation. Sum these weights for the evidence. Divide the desired source weight by that sum.

    #worked[Line A supplies 60% of parts with 2% defective. Line B supplies 40% with 5% defective. Given a defective part, what is the probability it came from B?]

    #table(columns: (auto, 1fr, 1fr, 1fr),
      [Line], [Made], [Faulty], [Good],
      [A], [6,000], [120], [5,880],
      [B], [4,000], [200], [3,800],
      [All], [10,000], [320], [9,680],
    )

    P(defect)=0.6×0.02+0.4×0.05=0.032. The posterior for B is 0.4×0.05/0.032=200/320=0.625. If instead asked for a defect given B, read 200/4,000=0.05.
  ],
  [
    #topic("Q6a", [At least one], hint: [complement])

    *Count failures first.* In n independent trials with success probability p, no successes has probability $(1-p)^n$. Subtract from 1 for at least one. With different independent probabilities, multiply the individual failure probabilities.

    #worked[At least one six in two fair rolls gives 1−(5/6)²=11/36. Exactly one six gives 2(1/6)(5/6)=10/36. The missing 1/36 is the outcome with two sixes.]

    *Minimum trials.* To reach probability q of at least one success, solve $(1-p)^n$≤1−q. Divide log(1−q) by log(1−p) and round up. The inequality reverses because the denominator is negative. Assume 0 < p,q < 1.

    #worked[For a six with probability at least 0.5, log(0.5)/log(5/6)≈3.80. Use four rolls. Three give 0.4213 and four give 0.5177.]

    #topic("Q6b", [Exactly k hits], hint: [binomial])

    Check four conditions. The trial count n is fixed, each trial is success or failure, trials are independent and p stays constant. Put q=1−p. One specific order with k successes has probability $p^k q^(n-k)$. Multiply by C(n,k) for all orders.

    #table(columns: (auto, 1fr),
      [Question], [Compute],
      [Exactly k], [P(X=k)=C(n,k)$p^k q^(n-k)$],
      [At most k], [Sum from 0 through k],
      [At least k], [1−P(X≤k−1)],
      [More than k], [1−P(X≤k)],
    )

    #worked[Five independent trials with p=0.2. Exactly two gives 10×0.2²×0.8³=0.2048. At least two gives 1−0.8⁵−5×0.2×0.8⁴=0.26272.]

    #topic("Q6c", [No replacement], hint: [finite pool])

    #flow([Choose marked], [Choose others], [Divide by total])

    A pool of N items contains K marked ones. Draw n uniformly without replacement. For exactly k marked, choose k marked and n−k unmarked, then divide by the total number of subsets of size n.

    #worked[Four marked among ten. Pick three. Exactly two marked gives C(4,2)×C(6,1)/C(10,3)=36/120=0.3. At most three marked items can appear in a sample of three.]

    #topic("Q6d", [Mean and spread], hint: [moments])

    *Binomial mean* E(X)=np. Variance Var(X)=np(1−p). Standard deviation is the square root of variance. For the finite pool above, E(X)=nK/N. Multiply the binomial variance at p=K/N by (N−n)/(N−1) for N>1.

    #worked[For five trials with p=0.2, mean=1, variance=0.8 and standard deviation≈0.894. For the draw of three from ten, mean=1.2 and variance=3×0.4×0.6×7/9=0.56.]
  ],
)

#sheet(front, back)
