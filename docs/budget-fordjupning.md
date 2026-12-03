# Fördjupning om budget i Azure

Jag bad Codex föreslå en budget för min Azure-resursgrupp. Förslaget finns i [budget-ai.bicep](../infra/budget-ai.bicep) och sätter en månadsbudget på 250 kr. Det skickar en e-postvarning när den faktiska kostnaden når 80 procent (200 kr). E-postadressen anges som parameter.

## Resultat från what-if

Jag körde `az deployment group what-if` mot resursgruppen `BelleSangthong` med startdatum 1 december 2026 och en exempeladress. Azure svarade `Succeeded` och visade en ändring, `Create` för `budget-ai-monthly`. Ingen budget skapades.

## Jämförelse med kursmallen

Kursmallen sätter 250 kr för hela kursperioden, 1 oktober–11 december 2026. Den varnar när den faktiska kostnaden når 50 procent (125 kr) och när prognosen överstiger 100 procent. [Kursens budgetmall](https://kursrum-devops.pages.dev/budget)

AI-förslagets budgetbelopp återställs varje månad, så den sammanlagda kurskostnaden kan överstiga 250 kr även om varje månad ligger under budget. Förslaget varnar dessutom vid ett högre belopp och saknar prognosvarning. Kursmallen passar därför bättre för att följa kostnaden under hela kursen.