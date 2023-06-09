_⚠️ This page records the original project envisioning. We have moved on! See the main project repository for the latest thinking._ 

# Project Proposal

01/02/22

> Abstract: Can you explain the whole project and its expected outcome(s). (1200 characters)
 
We will demonstrate a new globally inclusive version of the World Wide Web, a "collaborative medium, a place where we can all meet and read and write" – Sir Tim Berners-Lee, 2005.

The first implementation of the Web was read-only, and while content editing has become a feature since ("Web 2.0"), it has been fenced into isolated 'platforms'. We will demonstrate a re-democratised version of the read/write Web, with multi-collaborator editable pages and data that can be owned by anyone, backed by universal identifiers, a standard data representation, and access control; in which no page or dataset is a silo. We call this "Web Zero".

For the implementation we will use m-ld, a software technology for solving complex information sharing problems, with decentralised capability. Web Zero will be an example of its use, prompting the question "HOW?" and driving potential users to assess and adopt the technology for their own projects.

In the course of the project features will be added to m-ld itself, some of which are already anticipated. The testing and roll-out of Web Zero will also provide scalability and resilience feedback, to be addressed in the project and beyond.

> Have you been involved with projects or organisations relevant to this project before? And if so, can you tell us a bit about your contributions?

I (George Svarovsky) have 23 years of experience developing research data management software, including applications used by thousands of scientists around the world. I developed m-ld initially as a personal project, but since April 2020 I have worked on it full-time to make the Preview release available, including authoring several open-source projects such as the specification, the Javascript engine, the website with demo and playground, and two template projects. I have also contributed to the open-source dependency "node-quadstore" and to the RDFJS Representation Task Force focus group of the RDFJS W3C Community Group.
https://www.linkedin.com/in/gsvarovsky/

Angus McAllister has 30 years of experience in ICT, working with a wide variety of technologies in a range of industries across commercial and public sector – translating business requirements into technology solutions, and identifying opportunities for technology to deliver business benefits.
https://www.linkedin.com/in/angus-mcallister/

The other m-ld.io Ltd founders, who are in advisory roles for this project, are:
- Rob Ellis, who has founded and built research data management and financial software companies in the UK.
- Jan Svarovsky, who has led the team developing Apple Maps visualisation and curation tools. Has also been a core engineer for Google Earth and Geo teams, as well as in medical imaging and gaming tech.

> Explain what the requested budget will be used for? Does the project have other funding sources, both past and present? (If you want, you can in addition attach a budget at the bottom of the form) Explain costs for hardware, human labor (sic), travel cost to technical meetings, etc.

The preview releases of m-ld (specification up to 0.6.5, Javascript engine up to 0.8.1) have been self-funded.

The NLnet Foundation is funding the development of m-ld's security specification (threat modeling, design, prototype and formal analysis) through its NGI Assure programme. This project is mid-way through the prototyping phase with no major impediments and is expected to complete successfully before the start of this Web Zero project.

The budget for this project will fund:
- Functional specification of the Web Zero concept
- Establishment of a public project with backlog, and engagement with user and Web technology communities
- Development of an open-source demonstration implementation of Web Zero using m-ld
- Testing of the implementation, comprising unit and system tests; automated using continuous integration
- Required feature development in m-ld, including but not limited to: integration with OpenID Connect authentication; SHACL shape constraints; binary literals; collaborative text editing (see technical challenges for detail)

The primary cost is for software engineering. No additional hardware is required.

> Compare your own project with existing or historical efforts. (e.g. what is new, more thorough or otherwise different)

Existing efforts to deliver a next-generation decentralised Web are primarily driven from two directions: the blockchain/"crypto"-based "Web3" (exemplified by Ethereum), and the semantic web/personal data stores-based "Web 3.0" (exemplified by the Solid Project).
https://gitter.im/solid/chat?at=61dc4851526fb77b31710541

Both of these directions comprise comparatively large, complex, multi-layer and multi-component ecosystems of projects and specifications, which are intended to (eventually) lead to a read/write Web with characteristics, somewhat, but not entirely, common to both. However the foundation stones chosen have tended to make the dream onerous to realise:

Blockchain technology necessarily requires consensus for all transactions, which incurs a bottleneck at the very heart of the platform, leading to disproportionate and ever-increasing storage and energy costs when compared to the actual useful compute power available in the distributed system. This limitation has been partially worked-around in various ways, but without standardisation, leading to fragmentation of competing platforms.

Personal data stores seek to allow data owners more freedom to control their data, by storing it on their own devices or easily moving it between storage providers. The initial implementations are, however, server-based, and at the same time do not provide enterprise- or cloud-class resilience features like data replication, making them practically unreliable in real life use, as well as missing offline and collaboration features which are now expected in cloud apps.

m-ld adopts insights from both of these directions but orients fundamentally to having shared live information as its foundation. This means that responsiveness and replication are the baselines, onto which other features are built. We are demonstrating, with a current project, that consensus models are compatible with this approach; and our adoption of linked data as a base representation means we inherit its approach to data portability and decentralised extensibility.

It is also important to our project that we keep these and other principles separate from our present implementation, with public documentation of our vision, API and protocol specification. Therefore we intentionally seek to minimise technical lock-in, in order to encourage adoption.

Other technologies for live data sharing have arisen in recent years, such as pure data structures (Automerge, Yjs, GUN), and local-first replicated databases (PouchDB, OrbitDB). These do not yet seek to widen their horizons by supporting other concurrency models and linked data.

This proposed project will provide a demonstration of our vision, with a prototype of a read/write Web usable by humans and remixable and extensible by technologists.

> What are significant technical challenges you expect to solve during the project, if any? (optional but recommended)

The fundamental operation and resilience of the m-ld core protocol has been demonstrated with a demo app, playground, template projects and with 'chaos' testing. This forms the basis of our confidence to deliver the Web Zero concept demonstration in a small project.

The delivered demonstration will primarily comprise the ability to create read/write Web "pages", having the general scope and features of typical "static" Web 1.0 pages – but being fully writable, by authorised participants, without needing to be stored on any central server. (So, for clarity, we do not intend to provide the full functionality of a Web 2.0 platform like a social network – unless one actually arises naturally from page building blocks.) The functionality therefore has cosmetic similarity to website builders like WiX and productivity software like Google Docs, but with decentralised privacy and collaboration.

As the Web Zero pages will be hosted in ordinary web browsers, the essence of the implementation is to map some significant features of the browser Document Object Model (DOM) onto a m-ld "domain" (the m-ld document/dataset). Minimal UI controls will be provided to allow these features to be edited in-line, suitable for the demonstration.

Access control will be provided using a development of the prototype created in the security project. For the purpose of a live web application this will need to be integrated with a real identity system; we propose to use a generic OpenID Connect integration so that existing web identities such as social networks and GitHub can be used.

As expected for any non-trivial project using m-ld, we expect to use schema constraints to provide automated resolution of conflicting concurrent edits. The existing constraints system will be improved to support a small subset of SHACL shape constraints, registered in the data (the technical basis for this having been explored in the security project).

For visual appeal, the Web Zero demonstration must support images. Efficient deployment of binary content in RDF literals calls for optimisation work in the m-ld protocol, processing and storage layers.

A key feature of Web Zero pages must be simultaneous collaborative editing by multiple users. This is native to the concurrency model in m-ld, but the behaviour for text blocks would benefit from integrating a text CRDT; this is also useful as a demonstration of how to extend the base m-ld concurrency algorithm. This will be implemented on a best-effort basis within a timebox (to avoid a potentially unbounded task, given this is a topic of active academic research).

> Describe the ecosystem of the project, and how you will engage with relevant actors and promote the outcomes? (e.g. which actors will you involve? Who should run or deploy your solution to make it a success?)

During the course of the project, we will engage with m-ld’s existing virtual community, ancillary communities (such as Federated Bookkeeping, Solid, etc.) and new communities in relevant domains (e.g. collaboration software, blockchain platform users). We will seek to raise awareness of the possibilities afforded by m-ld and its fundamental vision, in those contexts, through participation in online fora (Gitter, Stack Overflow, Quora, etc.) writing articles (on Medium and LinkedIn), and giving talks at relevant events.  

The actors in question are predominantly developers working on projects encountering the challenges outlined above that this project seeks to address. It is these same individuals, and the organisations and communities they represent, who should use m-ld to benefit from its capabilities.
