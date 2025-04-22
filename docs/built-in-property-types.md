# https://docs.developers.optimizely.com/content-management-system/docs/built-in-property-types

Optimizely Content Management System (CMS) content is built up by models with properties that store and present data. You can use many built-in property types in your models and create your own.

You can use most property types as instance or list properties. Some types are list types themselves; those cannot be modeled as lists.

## Common property types

`StringLength``String``StringLength``String``XHtmlString``Range``Int``Range``DateTime``Range``Double``Boolean``PageType``<Url to content>/BlobPropertyName``Blob`## Work with other content

To refer to existing content, use the Link or LinkCollection to create internal or external links.

`Link``LinkCollection`- Use ContentArea to display content from other content.
- Use ContentReference, ContentReferenceList, or URL to link to a single content of a specified type.
- Use the AllowedTypes attribute to further restrict the kind of links that can add to a property (although there are a few known limitations).

`ContentArea``ContentReference``ContentReferenceList``URL``AllowedTypes`Use a content reference with many UI hints to select different entities in CMS, such as a block, a media item, a block folder, or a media folder.

`PageReference``ContentReference``ContentReference``UIHint.MediaFile``ContentReference``UIHint.Image``IContentVideo``ContentReference``UIHint.Video``ContentReference``Url``UIHint.MediaFile``UIHint.Image``UIHint.Video``ContentArea``Url``AllowedTypesAttribute``LinkItemCollection``AllowedTypesAttribute``LinkItem``AllowedTypesAttribute``ContentReferenceList`## Select predefined values

You can use the following solutions to create drop-down lists and check box lists:

## Validation attributes

CMS supports the following validation attributes that are part of the .NET:

- Range
- StringLength
- RegularExpression
- EmailAttribute

You can create custom attributes that implement either ValidationAttribute. See Write custom attributes.

`ValidationAttribute`Updated 10 months ago

