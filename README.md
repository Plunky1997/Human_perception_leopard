## Examining Perspectives of Estate Workers with a View to Managing Human-Leopard Encounters in the Hill Country of Sri Lanka

### R. Navoda S. De Zoysa, Vimukthi R. Gunasekara, T. Saminda P. Fernando, Madura De Silva, M. R. Wijesinghe

### [![DOI](https://img.shields.io/badge/DOI-10.5281%2Fzenodo.22924897-blue.svg)](https://doi.org/10.5281/zenodo.22924897)
__________________________________________________________________________________________________________________________________________

## Abstract
Human-wildlife interactions pose significant challenges in biodiversity-rich nations, particularly where apex predators inhabit anthropogenic landscapes. In Sri Lanka, the endangered and endemic leopard (Panthera pardus kotiya) ranges into central highland tea plantations, leading to frequent encounters with estate workers. This study evaluated community perspectives by comparing three estates in an encounter hotspot (Ambagamuwa: Norwood, Dick Oya, Venture) with a low-encounter reference site (Morning Side, Sooriyakanda). A semi-structured questionnaire was administered to 227 randomly selected estate workers. Data were analyzed using composite-based structural equation modeling (cSEM) across three latent concepts: knowledge about the leopard (KNOW), perceived intensity of interactions (INTE), and perspectives on managing interactions (MANA). The cSEM analysis revealed that location had a minimal, non-significant effect on the knolwege on the leopard (R2 = 0.094). However, location strongly influenced the perceived intensity of interactions (R2= 0.510) and management perspectives (R2= 0.510, R2 = 0.422). Residents in hotspots experienced severe psychological strain; 85.3% in Norwood viewed the leopard as a stress factor, and over 82% across all Ambagamuwa estates expressed concern regarding ongoing interactions. Norwood showed the highest comparative effect in terms of interaction intensity (effect estimate = 1.04, p < 0.001). Conversely, management perspectives were heavily driven by institutional support. Dick Oya showed a highly significant effect for management engagement (effect estimate = 0.74, p < 0.001), where 67.2% of workers received safety guidelines and 62.3% deemed support of local authorities as adequate. Community confidence relies heavily on institutional guidance (CDG, loading = 0.7619) and support of authorities (ALA, loading = 0.8523), while resettlement as an option was rejected. Mitigating distress requires shifting from generalized awareness to localized safety protocols and reinforced institutional backing. 

## Repository Directory

### codes
  * [SEM_6.R](./Code/SEM_6.R). R script conduct the composite-based structural equation model to see how the considered locations affect on people perception of  human-leopard interaction. This also consist the testing for the non-response bias for each location on each variable (see code lines:195-339)
 

### data

  * [Main.csv](./Data/Main.csv). Table representing the responses of questionnaire participants related to the human-leopard interaction targeting on knowledge, intensity of the relationship and the management.
    
      | column | meaning |
      |--------|---------|
      | MSite | Main site of the study (two levels: CH - Central Highland, ES - Eastern Singharaja) |
      | CODE | Questionnaire form Identification number |
      | Location | Estate area of the responders who have participated for the questionnaire survey (Four levels: Norwood,  Dik oya, Venture, Morning Site) |
      | DRY | Duration of residency of the responders who have participated for the questionnaire survey (Three levels: < 10 years, 10 - 20 years, > 20 years) |
      | Gender | Gender of the responders who have participated for the questionnaire survey (Two levels: Male, Female)|
      | Age | Age of responders who have participated for the questionnaire survey (Five levels: > 55 years, 18 - 25 years, 26 - 35 years, 36 - 45 years, 46- 55 years) |
      | Occupation | Occupation of the responders who have participated for the questionnaire survey (three levels: Estate worker, laborer, student) |
      | Education | Highest education qualification of the responders who have participated for the questionnaire survey (four levels: Primary, Secondary, Tertiary, and No formal education) |
      | ID | Respondent identified the leopard correctly from among four wildcats in Sri Lanka |
      | GCS | Aware of the conservation importance of the leopard |
      | BH | Aware that leopards enter the estates |
      | DS | Whether the responder has domestic livestock or pets |
      | DSType | The domestic animal name |
      | DA | Experienced leopard encounters with domestic animals |
      | DAType | With what domestic animal has the leopard encounter experience |
      | DP | Whether the respondent provide protection for the domestic livestock or pet
      | DC | Whether the respondent taken measures to protect domestic animals after any attack by the leopard |
      | AT | Whether the respondent think that the presence of domestic livestock or pet attract the leopard |
      | CDG | Have been provided with guidelines concerning reducing leopard encounters within the estate |
      | LAD | Whether the respondent sought advice from local authorities or expert about wildlife conflict involving the domestic livestock and pets|
      | EN | Encountered leopards within the estate |
      | ST | The presence of the leopard is a stress factor |
      | RC | Have taken measures to avoid leopard encounters within the estate by changing your daily routines |
      | ALA | Are of the view that support from local authorities  to mitigate human-leopard issues is adequate |
      | HL | Hopeless about ongoing human–leopard interactions |
      | RS | Be willing to resettle elsewhere due to the leopard-related issues |
      | HLC | Leopard issues are prevalent in the estate |

### Figures

  * [Figure_1.png](./Figures/Figure_1.png) Figure 1
  * [Figure_2.jpg](./Figures/Figure_2.jpg) Figure 2
  * [Figure_3.png](./Figures/Figure_3.png) Figure 3

---
## RData: Workspace environment of the analysis

* [cSEM.RData](./cSEM.RData) RData file containing the workspace environment of the [SEM_6.R](./Code/SEM_6.R) script


### Human_perception_leopard.Rproj

R Project for organizing/accessing data and code in RStudio IDE

