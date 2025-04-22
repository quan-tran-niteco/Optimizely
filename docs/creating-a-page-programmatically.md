# https://docs.developers.optimizely.com/content-management-system/docs/creating-a-page-programmatically

1. Decide where you want your page published in the structure of the website by specifying a ContentReference object pointing to the desired parent page, such as the start page, as in the following code:
var parent = ContentReference.StartPage;
1. Create an empty page with default values, according to the property settings of its page type, by specifying the parent under which to create the page and by specifying the page type:
C#IContentRepository contentRepository = EPiServer.ServiceLocation.ServiceLocator.Current.GetInstance<IContentRepository>();
PageData myPage = contentRepository.GetDefault<StandardPage>(parent);
1. After you create an empty page under the specified parent page programmatically, specify page property values before you publish the page, as shown in the following example:
myPage.PageName = "My new page";
The code example below shows how to define the user-defined property MainBody:
myPage.MainBody = "<p>This is produced programmatically.</p>";
The following case shows how to assign a content property when a typed model is not known:
myPage.Property["MainBody"].Value = "<p>This is produced programmatically.</p>";
1. Publish the newly created page by calling the Save method of the DataFactory class:
contentRepository.Save(myPage, EPiServer.DataAccess.SaveAction.Publish);

Decide where you want your page published in the structure of the website by specifying a ContentReference object pointing to the desired parent page, such as the start page, as in the following code:

`ContentReference`var parent = ContentReference.StartPage;

`var parent = ContentReference.StartPage;`Create an empty page with default values, according to the property settings of its page type, by specifying the parent under which to create the page and by specifying the page type:

```
IContentRepository contentRepository = EPiServer.ServiceLocation.ServiceLocator.Current.GetInstance<IContentRepository>();
PageData myPage = contentRepository.GetDefault<StandardPage>(parent);
```

`IContentRepository contentRepository = EPiServer.ServiceLocation.ServiceLocator.Current.GetInstance<IContentRepository>();
PageData myPage = contentRepository.GetDefault<StandardPage>(parent);`After you create an empty page under the specified parent page programmatically, specify page property values before you publish the page, as shown in the following example:

myPage.PageName = "My new page";

`myPage.PageName = "My new page";`The code example below shows how to define the user-defined property MainBody:

`MainBody`myPage.MainBody = "<p>This is produced programmatically.</p>";

`myPage.MainBody = "<p>This is produced programmatically.</p>";`The following case shows how to assign a content property when a typed model is not known:

myPage.Property["MainBody"].Value = "<p>This is produced programmatically.</p>";

`myPage.Property["MainBody"].Value = "<p>This is produced programmatically.</p>";`Publish the newly created page by calling the Save method of the DataFactory class:

`Save``DataFactory`contentRepository.Save(myPage, EPiServer.DataAccess.SaveAction.Publish);

`contentRepository.Save(myPage, EPiServer.DataAccess.SaveAction.Publish);`## 📘Note

Note

The method call requires that the current user has the proper permissions to publish a page in this location. This causes a problem if the current user is an anonymous user and you still want the page to be published programmatically. You can use another overload of the Save method to permit the publishing, even if the current user does not have the necessary permissions:
contentRepository.Save(myPage, EPiServer.DataAccess.SaveAction.Publish, EPiServer.Security.AccessLevel.NoAccess);

`Save``contentRepository.Save(myPage, EPiServer.DataAccess.SaveAction.Publish, EPiServer.Security.AccessLevel.NoAccess);`Updated 10 months ago

