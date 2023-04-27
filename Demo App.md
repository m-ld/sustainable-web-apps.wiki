# Demo App Possibilities

> Throughout the project we will demonstrate that the library is adoptable by creating and maintaining two web apps. One will be a vanilla Javascript app over the browser DOM. The other will be the same app built using React.js, to show how our library operates as a data layer solution compatible with this, and other, web MV* frameworks.

## requirements

Apps using Web Zero:
- are multi-user collaborative, with user authorisation
- persist data between sessions, in user storage or optional cloud backup
- demonstrate the advantages of Linked Data, both within the app and in the ability to integrate its data with other linked data apps

## ideas

### "wz pages"

This idea riffs directly off the original concept for Web Zero, which was a way to develop web _pages_ that are collaborative by default.

**wz pages** is a direct analogue of a conventional website builder like WiX, but oriented to simple, clean pages that are editable WYSIWYG. So, somewhat more like SimplyEdit.

The only real change is that instead of attempting to make **wz pages** _be_ Web Zero, **wz pages** is a Web Zero app. It therefore targets a somewhat more specific audience – end-users with some technical knowledge, who would perhaps have been tempted to put together an HTML page in the early days of the web. Later, they might have started a Wiki, or created a Google+ group page. However, they are bothered by the Web 2.0 model.

The motivating use-case for the app is a university research group. They want a place to communicate their latest thoughts, findings, events, announcements, contact details, etc.

We certainly don't want to build a fully-featured website builder; so the **wz pages** model is both very basic and very free-form; more like a way to plop editable content boxes into a mostly-predetermined layout. We shouldn't get too carried away with this, because we only want to show the potential; the demo version could just be an ordered list of text boxes, down the middle of the page, with some (un-editable) default meta-information to one side.

![Jane Doe](img/wz-page-list.wireframe.svg)

The data in a **wz page** is, of course, linked data. The **wz pages**-specific data is layout information – markup. But markup of what? Whatever you put in!

Drop in a person's details, and you get the person as a list item with the properties being editable in the text box. In this case, the markup is just where that person's details appear in the overall list.

```json
{
  "@context": "http://schema.org/",
  "@type": "Person",
  "name": "Jane Doe",
  "jobTitle": "Professor",
  "telephone": "(425) 123-4567",
  "url": "http://www.janedoe.com"
}
```
becomes

![Jane Doe](img/wz-page-janedoe.wireframe.svg)

Of course there are many ways we could improve this experience (that's the point!). To get to the power of linked data quickly, though, the next magic to add is to be able to include Persons whose data is not pasted in, but _referenced_, e.g. from a convenient JSON-LD end-point. Then, show that such persons are not editable here, but can still be included in meta-information.