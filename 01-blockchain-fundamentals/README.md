# Assignment 1 — Blockchain Fundamentals

**Status: DONE (documentation)**

## Maqsad

Bitcoin payment ka safar samajhna hai: wallet se transaction banti hai, network usay check karta hai, miner usay block mein dalta hai aur phir payment confirmed hoti hai. Saath mein ye bhi samajhna hai ke Ethereum is model ko aagay kaise barhata hai.

## Use case

Aik banda doosre bande ko Bitcoin bhejta hai. Bank beech mein nahi hota. Poora network check karta hai ke bhejne walay ke paas waqai wo Bitcoin hai aur wo pehle kahin aur kharch nahi ho chuka.

## Bitcoin payment ka flow

- Wallet transaction banata hai aur private key se sign karta hai. Sign karne ka matlab hai ke sirf asal owner ne payment approve ki hai.
- Transaction network ke nodes tak jati hai.
- Har node check karta hai ke signature sahi hai, bhejne walay ke paas balance hai aur wahi Bitcoin do jagah kharch nahi ho raha.
- Miner sahi transactions ko aik block mein jama karta hai.
- Miner proof of work karta hai. Is kaam ki wajah se purana block badalna bohat mushkil aur mehnga ho jata hai.
- Block chain mein lag jata hai. Uske baad jitne naye blocks aate hain, payment utni hi zyada confirmed samjhi jati hai.

## Nodes aur miners ka kaam

Node rules check karta hai. Ghalat signature, ghalat balance ya double spend wali transaction node accept nahi karta.

Miner block banata hai aur proof of work karke usay chain mein lagata hai. Is kaam par miner ko reward aur transaction fees milti hain.

## Ethereum ka farq

Bitcoin ka asal kaam digital money transfer hai. Ethereum ne is model mein smart contracts add kiye. Smart contract blockchain par chalne wala code hai. Is se token, NFT, lottery, stablecoin aur bridge jaisi cheezen banti hain, jahan rules code mein likhe hote hain aur network un rules ko chalata hai.

## Result

Is assignment mein code nahi hai. Ye baaki assignments ki bunyad hai: wallet, signature, node, block, confirmation aur smart contract ka concept.
