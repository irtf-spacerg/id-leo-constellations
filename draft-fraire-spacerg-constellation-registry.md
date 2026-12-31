---
title: "A Registry of Announced, Filed and Deployed Satellite Constellations"
abbrev: "Constellation Registry"
category: info
docname: draft-fraire-spacerg-constellation-registry-latest
submissiontype: IRTF
number:
date:
consensus: true
v: 3
area: IRTF
workgroup: "Systems and Protocol Aspects for Circumstellar Environments"
keyword:
 - satellite constellation
 - LEO
 - spectrum filing
 - ITU
 - megaconstellation
venue:
  group: "Systems and Protocol Aspects for Circumstellar Environments"
  type: "Research Group"
  mail: "space@irtf.org"
  github: "irtf-spacerg/id-leo-constellations"
  latest: "https://irtf-spacerg.github.io/id-leo-constellations/draft-fraire-spacerg-constellation-registry.html"

author:
 -
    fullname: "Juan A. Fraire"
    organization: Inria
    email: "juan.fraire@inria.fr"
 -
    fullname: "Dan York"
    organization: Internet Society
    email: "york@isoc.org"

normative:

informative:
  I-D.piraux-space-constellation-code:
  I-D.sastry-spacerg-space-research-infra-typology:
  REGISTRY:
    title: "SPACERG Satellite Constellation Registry"
    target: https://irtf-spacerg.github.io/id-leo-constellations/registry/
    author:
      org: IRTF Space Research Group
    date: false
  RES35:
    title: "Resolution 35 (Rev.WRC-23): A milestone-based approach for the implementation of frequency assignments to space stations in a non-geostationary-satellite system in specific frequency bands and services"
    target: https://www.itu.int/en/ITU-R/space/Documents/RES35%28REV.%20WRC-23%29.pdf
    author:
      org: International Telecommunication Union
    date: 2023

--- abstract

Aggregate figures for the number of satellites planned for low Earth orbit are widely quoted and rarely traceable.
They mix quantities that are not comparable: satellites already in orbit, satellites a national regulator has authorised, satellites applied for and not yet granted, and satellites that exist only in an announcement.
For a single system these can differ by orders of magnitude.
Which one a headline figure refers to decides whether it describes infrastructure or intent.

This document describes a community-maintained registry that keeps the four apart and requires every number in it to carry a citation and an evidence grade.
It sets out the data model, the taxonomy of regulatory commitment, the rules that separate primary regulatory sources from secondary reporting, and the criteria for inclusion.

--- middle

# Introduction

Research on satellite networking rests on assumptions about scale.
How large will future constellations be, how many operators will share the spectrum, and how much coordination load will land on national regulators and on the International Telecommunication Union (ITU)?
Those assumptions usually come from press coverage and from aggregate trackers.

The problem runs deeper than careless reporting.
The quantities underneath are genuinely different, and they are all published under one label.
A constellation may have satellites in orbit, a national licence for a larger number, an application pending for a larger number still, an ITU filing declaring more again, and a press release describing something else entirely.
All five are true statements.
However, presented as a single figure for "planned satellites", four of them disappear.

This registry exists to keep them apart.
It forecasts nothing and predicts nothing about what will eventually fly.
What it records is narrower: who filed what, with which authority, at what stage of which process, and every number traceable to a document.

## The four quantities

The registry distinguishes:

* **launched**, satellites launched to date, including those lost at launch and those since deorbited;
* **licensed**, satellites a national regulator has granted authority to operate;
* **filed**, satellites requested from a regulator or declared to the ITU, whatever the outcome;
* **announced**, satellites described publicly with no filing behind them that can be found.

An ITU filing counts as filed at every stage, including the last one, notification.
Where a source gives it, a record also carries the number of launched satellites that are still in orbit.

Keeping these four apart is the registry's main design constraint.
Most of the schema follows from it.

## Why a filing is not a plan

A filing is a claim on spectrum priority, and nothing in it obliges anyone to build.
Commitment, where it exists at all, comes mostly from national regulators.
Some administrations attach dated deployment milestones to an authorisation, with a financial instrument behind them and a defined consequence for missing them.

Even so, two grants can carry very different commitments.
One may require a surety bond and half of the satellites at its first milestone, while another waives the bond and accepts a single satellite.
One may cover the whole communication service of a system, while another covers only its backup control radio.
The registry therefore records the milestones and the scope of each grant next to the number of satellites.

The ITU process has milestones for some systems.
Resolution 35 {{RES35}} applies to non-geostationary systems in certain frequency bands and services, and cuts the number of notified satellites when too few have been deployed by fixed dates.
It takes effect late, once the regulatory period for bringing a filing into use has ended, and it involves no financial commitment.
The earliest ITU stage, advance publication, confers no coordination priority and costs an administration very little.

# The registry

The registry is maintained in the repository that also hosts this document, and published as a searchable page with JSON and CSV exports {{REGISTRY}}.
It follows the contribution model of the SPACERG research infrastructure registry described in {{I-D.sastry-spacerg-space-research-infra-typology}}: one machine-readable record per entry, added and corrected by pull request, validated automatically on submission.
Contributors who prefer not to use git can fill in a form on the registry page, which prepares the record and opens an issue with it.

The registry changes continuously, as filings are made, granted, modified and withdrawn.
Its records are only comparable over time if the quantities and the rungs of commitment defined in this document keep their meaning, so changing one of those definitions requires an update to this document.

## Status of an entry

An entry in the registry is a dated observation of public records, and it confers no status.
It grants no rights or priority, implies no endorsement, and creates no obligation for the operator, who is neither asked nor expected to register.
Anyone can propose a record or a correction, and the evidence for it is always a document produced elsewhere.
The authoritative records stay with the bodies that keep them: national regulators for authorisations, the ITU Radiocommunication Bureau for satellite network filings and the Master International Frequency Register for recorded assignments, and the United Nations Register of Objects Launched into Outer Space for launched objects.
Where a record and one of those sources disagree, the record is corrected, or it states why it differs, for instance when a register lags behind launches.

The maintainers have no authority over any system the registry describes.
Their responsibility is limited to applying the validation and evidence rules of this document, re-verifying records, and correcting errors when they are reported.

Because records are anchored on filing references, records kept by different groups can be merged, and duplicates can be found by those references.
Several registries could therefore share this data model and exchange records without a central registrar.

## One record, one authorisation

A record describes one authorisation.
Where an operator holds several authorisations, for example for successive generations of a system, each gets its own record, anchored on its own filing reference, so a reader checking a number has exactly one document to open.
Modifications, amendments, waivers and partial grants acting on that same authorisation become dated events inside the record.
A family identifier lets a reader roll several records up to the operator level, without the data model having to claim that one licence equals one company.

Some systems have no public filing at all, constellations procured under classified government contracts being the obvious case.
Those records carry a written statement of why no filing reference exists.
An empty field would say the same thing far less usefully.

## Evidence grading

Every count, filing reference, regulatory act and orbital shell points to a source.
Descriptive fields, such as spectrum and launch dates, rest on the sources listed in the record.
Every source carries a grade, and that grade follows from the kind of document it is.
Contributors do not choose it.

Primary sources are the filing itself or the regulator's own act: ITU records and publications, national regulator orders, applications and dockets, operator technical documentation submitted to a regulator, and treaty registers of objects launched into space.
Pleadings by third parties, such as petitions and comments, are primary only for what they themselves say and ask for.
Secondary sources are everything else, including operators' own web pages and press releases, trade press, tracker sites, encyclopaedias and conference presentations.

Secondary sources are permitted, and for some jurisdictions they are all that exists.
They may not stand in silently for a filing that exists and has not been read.
Where a primary source exists and nobody has consulted it, the record says so, so the gap stays visible and someone can close it later.

The failure mode this guards against is ordinary, and almost invisible once it has happened.
A figure originating in a press release is quoted by a tracker, the tracker is cited by an encyclopaedia, the encyclopaedia is cited by a paper, and the number arrives in the literature indistinguishable from one that was authorised.

## Regulatory commitment as a ladder

Each record sits at the strongest rung of regulatory commitment it has demonstrably reached.
The following questions are asked in order, and the first one answered with yes gives the rung.

1. Are satellites of the system in orbit, other than demonstrators?
   It is in orbit.
2. Has a national regulator granted authority to operate it, in full or in part?
   It is authorised.
3. Is an application for it pending before a national regulator?
   It is applied for.
4. Has an administration notified it to the ITU?
   It is notified.
5. Has an administration requested ITU coordination for it?
   It is at the coordination stage.
6. Has the ITU published it in advance?
   It is at the advance publication stage.
7. Has an identifiable operator or public body announced it?
   It is announced.

Some systems are procured by a public body under contract before any licence or filing can be found.
The contract commits money and contractors, but it grants no spectrum, so such a system counts as announced and the contract is recorded as an event.

The ladder is what makes an aggregate safe to publish.
Totals are given per rung, and the shape of that distribution usually says more than the sum does.
Each rung reports only its own quantity: a system in orbit contributes the satellites it has in orbit, and its licensed number stays in the record.

## Orbital geometry

Where a system's orbital geometry is known, each shell is recorded with the parameters given in the filing, together with the notation defined in {{I-D.piraux-space-constellation-code}} where the geometry can be expressed in it.
Each code also records how much of it came from the cited source and what was assumed, so a consumer gets the value and the grounds for it together.

Applying that notation to real filings turned out to be informative in both directions.
The main obstacle is the phasing factor, which the notation requires and filings almost never state.
A shell whose altitude, inclination, planes and satellites per plane are all in the filing still has no code unless somebody assumes a phasing value.

Some classes of authorised geometry cannot be expressed at all: orbital parameters given as ranges or as envelopes instead of fixed values; elliptical orbits with station-keeping tolerances; and shells whose satellite count is not divisible by their plane count.
Others can be expressed only with a loss.
Distinct plane groups sharing an altitude and inclination can be written as joined shells, which hides that they form a single one.
An orbit chosen for its sun-synchronous local time, a repeating ground track, or formation flying keeps its altitude and inclination in the code and loses the constraint that defines it.
Both kinds are flagged in the records, because a bare code would misdescribe them.

## Point-in-time observations

Registry entries are observations at a date.
Regulatory states move, applications are granted in part or deferred, licences are modified, ITU filings are suppressed, and operators are acquired.
Each record therefore carries a last-verified date.
A record nobody has re-checked in a long time is flagged, so that staleness shows on the page instead of being quietly trusted.
The plan is to re-verify the registry every six months, starting with the records whose regulatory state is most likely to have changed.

Corrections are as welcome as additions.
The most valuable contribution is a provenance upgrade: taking a record that rests on secondary reporting, reading the filing it refers to, and replacing the source.

## Scope and inclusion criteria

The registry covers constellations providing Internet access or Internet-related services, including direct-to-device systems and orbital data centres.
Systems flown for imaging, remote sensing or navigation, and those that serve purely as IoT or sensor networks, are outside its scope, although general satellite trackers include them.
A direct-to-device system that carries IoT traffic alongside other services is in scope, because the service it offers is connectivity.
Totals from this registry therefore will not match a general tracker's totals, which is why the scope statement is published alongside them.

Within that scope, an entry meets three criteria:

* the system has or plans ten or more spacecraft, and is operational, being deployed, licensed, filed with a regulator, or publicly announced by an identifiable operator;
* at least one source with a stable URL can be cited for it;
* it is anchored on a filing, or states why no public filing exists.

Cancelled and retired systems stay in the registry.
The ratio of announced to flown systems is itself a research result.

## Limits of the totals

Totals drawn from the registry are floors.
A record whose count could not be sourced contributes zero, and a system nobody has recorded is missing altogether.

Source coverage also varies by country.
In some, the application, the grant, its milestones and the spectrum are all in a public docket.
In others the ITU filing is the only public document, or there is none, so a system can appear on a weaker rung than the one it has really reached.
A comparison between countries drawn from these records partly measures how open their regulators are.

# Relationship to other SPACERG work

This registry is complementary to the research infrastructure typology and registry of {{I-D.sastry-spacerg-space-research-infra-typology}}.
That work catalogues what researchers can experiment with; this one catalogues what is being built and what has been claimed.
The two share a contribution model, a validation approach and the publication mechanics, and they are meant to be used together.

The orbital geometry recorded here is expressed, where possible, in the notation of {{I-D.piraux-space-constellation-code}}, so that tools accepting it can read those shells.

# Security Considerations

This document describes a registry of public information about satellite systems and introduces no protocol mechanisms.
Records are compiled from public regulatory filings and public reporting.

# IANA Considerations

This document has no IANA actions.

--- back

# Acknowledgments
{:numbered="false"}

This registry grew out of a survey of announced and filed constellations presented to the SPACE Research Group by Dan York at IETF 126 in Vienna, and the discussion that followed it.

The initial data set was compiled with the assistance of an AI coding assistant, working under the direction of the maintainers.
The registry's provenance and validation rules are partly a response to that fact: every count resolves to a declared source, grades are fixed by document type, and the automated checks reject any record that breaks either rule.
The repository documents this in full.

The authors thank Nitinder Mohan, Carlos Martinez-Cagnazzo, Ali Rezaki, Gianpaolo Scalone, Kurtis Heimerl and Rick Taylor for their comments in that discussion.
Most launch and in-orbit counts in the registry come from the public tables of Jonathan McDowell.
