# servexcloud-azure-platform

Enterprise-grade Azure Landing Zone byggd med Terraform.

Detta repository är en del av ett examensarbete inom Cloud & ICT Engineer-utbildningen på Lernia Alvik (2026).

## Arkitekturöversikt

Plattformen följer Microsofts Cloud Adoption Framework (CAF) och implementerar Azure Landing Zones med:

- Hierarkisk struktur av Management Groups
- Subscription vending via Azure Verified Modules
- Hub-and-spoke nätverkstopologi
- Centraliserad loggning och monitoring
- Policy-baserad governance med automatisk arvning

## Repository-struktur

| Mapp | Innehåll |
|------|----------|
| `modules/` | Återanvändbara Terraform-moduler |
| `platform/` | Plattformsinfrastruktur, deployas i numerisk ordning |
| `workloads/` | Demo-applikationer som körs ovanpå plattformen |
| `docs/` | Arkitekturdokumentation och beslutsunderlag |
| `.github/workflows/` | CI/CD-pipelines (GitHub Actions) |

## Förutsättningar

- Azure-tenant med Microsoft Customer Agreement (MCA) eller Enterprise Agreement (EA)
- Terraform >= 1.6
- Azure CLI >= 2.50
- Git
- En service principal med Owner-rättigheter på tenant root management group

## Driftsättningsordning

1. `platform/01-management-groups` — Skapar MG-hierarkin
2. `platform/02-policies` — Lägger på baseline-policies
3. `platform/03-subscriptions` — Skapar subscriptions via vending
4. `platform/04-connectivity` — Hub-VNet och delade nätverkstjänster
5. `platform/05-identity` — Identitetsrelaterade resurser
6. `platform/06-management` — Log Analytics, monitoring

## Säkerhet

- Inga secrets eller state-filer commitas till repot (se `.gitignore`)
- State lagras krypterat i Azure Storage med private endpoint
- All åtkomst sker via service principal med tidsbegränsad credential
- Pull request-baserat arbetsflöde med plan-validering före merge

## Licens

MIT