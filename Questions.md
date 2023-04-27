_⚠️ This page records a Q&A from the project envisioning. We have moved on! See the main project repository for the latest thinking._ 
 
> Does Web Zero depend on the willingness to run software from every third party webpage you want visit (effectively killing off browser security extensions like NoScript that mitigate these risks)?

No. The trust model of Web Zero is anchored in the browser. We need to distinguish between the "page" resource that is loaded by the browser (the "web page"), and the "page" content that is loaded by the scripts on the web page (the "wz page"). The Web Zero web page is highly generic and contains only scripts that are universal to Web Zero – like generic controls, and m-ld itself. Since these are always the same it should be straightforward to whitelist these scripts in existing browser security extensions. In effect, the web page is the browser for a wz page.

This model also allows for other Web Zero-like apps (e.g. forks), hosted on their own web domains. These can even share wz page content with the Web Zero homepage, and each other, by addressing the relevant wz page address (a m-ld domain). Again, the scripts of such apps can be selectively controlled using existing browser extensions, because the app is a web page. This is like users selecting which browser to use.

![Web Zero browser model](./Questions.svg)

For this project, this analysis can now stop, because we will not support dynamic loading of scripts at the wz page level. This is not only for reasons of complexity and security; we also want to discover, through the ingenuity of early adopters, how useful web zero can be without wz pages loading custom scripts.

If custom wz page-specific scripts are required in future, the script will be declared in the wz page content, much like a web page, and will be subject to m-ld access control – so, only authorised participants will be able to declare the script (see below). However, the script still has to load in the browser environment (for example by [dynamic import](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Statements/import#dynamic_imports)), and so is also still fundamentally subject to browser controls.

> To what extent could Web Zero be made less dependent on (potentially harmful) remote Javascript, for instance through using an extension or bringing it along (from ones remoteStorage)?

This could be a great idea for controlling loading of dynamic extensions in future. There's potential for bring-your-own to cause byzantine faults if the extension affects basic data integrity, e.g. an embedded CRDT; so we would need to work out how to prevent this. However, it would be very neat for benign view-level customisations like better controls.

> For these editable pages, are you going to write something from the ground up or use an existing technology like [Lea Verou's MAVO](https://mavo.io/) or [SimplyEdit](https://simplyedit.io/)? Is what you envision similar to Muze:

[https://github.com/ylebre/simplyedit-hyperhyperspace](https://github.com/ylebre/simplyedit-hyperhyperspace)

The proposal presumes a ground-up effort. These projects do suggest a possibility for more page sophistication to be supported in the demo (e.g. quantity and quality of available editable page elements), assuming the initial cost of integration is low enough. They do both seem to have the option to use custom storage back-ends, but changes are committed to storage at the whole-document level, and each control has an edit/save usage pattern, rather than a continuous live edit pattern. This may be for reasons of implementation complexity, but also usage complexity, such as ensuring that browsing users are not presented with distracting editing controls.

As the primary goal of our project is to explore a user experience that may not have been possible before, perhaps we should be satisfied with a lower level of sophistication in the demo but a very innovative live usage pattern; allowing the community to grow it from there. We would welcome your thoughts on this.

> How would decentralised access control for instance be dealt with, do you expect all participants to individually validate the OpenID Connect identities of others?

Access control for Web Zero will put into practice the scheme being prototyped in the current NLnet-funded project "Securing Shared Decentralised Live Information with m-ld". Background information can be found in the project [repository](https://github.com/m-ld/m-ld-security-spec).

User identity is not in-scope for decentralisation in this project, for a number of reasons. It is not a core focus area for m-ld; many research and industry projects already exist, but have not yet found widespread adoption; and we want to address the widest possible pool of candidate users. We will continue to ensure that Web Zero can adopt fully decentralised identity in future.

This drives the choice of OpenID Connect (OIDC), which allows integration with common Web 2.0 identities. Further, we will use an off-the-shelf identity federator like [Supertokens](https://supertokens.com/) to maximise the options available.

A consequence of using OIDC is that authenticated users are issued with JSON Web Tokens (JWTs) as proofs of identity and access rights. We will only rely on identity; because access control is decentralised into the m-ld domain using [Symmetric Unilateral Access Control](https://github.com/m-ld/m-ld-security-spec/blob/main/design/suac.md) (SUAC). The join between the two needs a little thought, as SUAC relies on verifiable signatures bound to end-user identity, which are not a typical requirement for OIDC apps. We intend to address this using a bridging cloud service as part of the Web Zero web app (see above; this is also an element that could be re-mixed in forks of Web Zero). This service would conceptually bind user OIDC identity to user public keys stored in m-ld domains, and by consequence to private keys stored (only) on user devices. We hope to ensure that these bindings are generally verifiable without resort to a service request, for example by including the end-user's public key as a claim in an identity token, whose signature can be verified using a well-known public key.

The trust model of validation of another user's identity is therefore, roughly: the Web Zero interface is telling me another user has a certain Web 2.0 identity; I trust this because the Web Zero app was loaded securely from the web domain shown in my browser and is verifying the token presented by that user, which I trust because I already trust the Web 2.0 service (at least/only! for identity management).

> Is there attribute based access control (along the lines of https://nlnet.nl/project/SolidControl)?

Yes. This is fundamentally supported by SUAC, in an extensible fashion. The prototype security implementation uses SHACL shapes to identify controlled data; currently in a very limited fashion, which we will extend as required. However we don't expect the initial demo will require very sophisticated granular controls; it will suffice to show that it's possible to have, say, a publicly-editable box in a wz page that is otherwise only editable by page owners.

(SolidControl is something we would like to [show compatibility with](https://github.com/m-ld/m-ld-security-spec/issues/8) in future, along with other Solid ideas).

> Wiki's have taught us that editable web pages are of great utility but that one can also run into abuse and edit wars. Is there provenance information included in Web Zero?

Yes. Provenance will also build on the design established in the m-ld security project, putting it into practice as required for the demo, and establishing a pattern for further development. One change we would like to consider is not to rely on a service for permanent storage of provenance information – rather, to have suitable metadata included into the domain itself, and therefore distributed with it, supporting greater overall scalability and lower operator costs. An example would be first-created and last-updated tags. This is another area that we would prefer to keep simple and take forward with a community.

> How can visitors of a page see who created what?

The audit tags suggested above would capture this information. Its display to the user is to be decided: it could be a pop-up control requested by a button in a toolbar, which may itself pop-up on hover, possibly only when the page is in a certain mode. Another option would be to have a separate page inspector control which displays information about a hovered element.

> Does this also mean edits are signed (e.g. with OpenPGP)?

Yes. As discussed above, users will actually have cryptographic key pairs bound to their chosen Web 2.0 credentials within the Web Zero app. To maximise approachability, we'd like to keep the key management invisible. However we accept that this introduces a risk: effectively Web Zero will be rolling its own (very minimal) Public Key Infrastructure, for example relying on browser local storage. As well as taking as much technical precaution as funds allow (e.g. against XSS, and considering key rotation), we'll document the security model openly, including a friendly disclaimer on the site itself*; and again, invite help to develop the ideas further.

<span>*</span> also to head off potential intellectual property and copyright issues for shared content.

> Can non-technical consensus (or lack thereof) be made visible and mitigated (e.g. when this occurs split into two or more 'forks')?

Yes. It's an essential feature of Web Zero that wz pages are trivial to create, from scratch or by forking; so a simple UI gesture will be available for this. There are some interesting implications which will need to be worked through as part of the project. For example, the default gesture should probably re-assign some base permissions in the fork to the forking user; and 'ownership' of Web Zero domains may need to be subject to controls (noting the superficial resemblance of m-ld domains to IANA web domains) – although we don't want to introduce central authorities if we can avoid it! That said, the spirit of this project is "just do it" – and explore what arises.
