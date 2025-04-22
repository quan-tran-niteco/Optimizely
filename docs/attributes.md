# https://docs.developers.optimizely.com/content-management-system/docs/attributes

## Configurable properties

The ContentType attribute is required for content types, and is located in the EPiServer.DataAnnotations namespace and has the following configurable properties.

`ContentType``EPiServer.DataAnnotations``AvailableInEditMode``Description``ContentType``DisplayName``ContentType``Order``ContentType``GUID``ContentType``GroupName``ContentTypes`## Access

The optional Access attribute defines which users, roles, and audiences have access rights to create content of a specific type in the user interface. Filtering based on this attribute is applied after ordinary access rights on content.

`Access`## 📘Note

Note

If the Access attribute is not present, any user (who has edit access) can create content of the specific type.

`Users``Roles``VisitorGroups``ContentType``Access``ContentTypes`## AvailableContentTypesAttribute

Use AvailableContentTypesAttributes to set which content types are available under a content instance; it has the following configurable properties.

`AvailableContentTypesAttributes``Availability``Include``Exclude``IncludeOn``ExcludeOn`The types given on Include, Exclude, IncludeOn, and ExcludeOn can be typed content directly, or it can be the type of an interface or a base class. Registered types that can be assigned to the specified type are included at registration. For example, if an interface is specified in an Include list, then typed pages that implement the interface are included.

`Include``Exclude``IncludeOn``ExcludeOn`Include differs from IncludeOn in the following ways

`Include``IncludeOn`- Include excludes typed content except that which is specified.
- IncludeOn does not exclude any content type for types that have all content types available.

`Include``IncludeOn`

Exclude differs from ExcludeOn in the following ways.

`Exclude``ExcludeOn`- Exclude – If types are not registered in Include, then registered page types are available except the types in the Exclude specifications.
- ExcludeOn  – If types are registered in Include, then those types are available except the types in the ExcludeOn specifications.

`Exclude``Include``Exclude``ExcludeOn``Include``ExcludeOn`

The following image shows how Availability is mapped to settings in the admin view.

`Availability`

## ImageUrl

Use the ImageUrl attribute to set the icon for content types. The icon is visible in the user interface when you create content.

`ImageUrl``Path`Updated 10 months ago

- Property attributes
- TemplateDescriptor and tags

