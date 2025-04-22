# https://docs.developers.optimizely.com/platform-optimizely/docs/setup-the-optimizely-dam-asset-picker-in-cms

When integrated with Optimizely Graph, Optimizely Content Management System (CMS) can fetch data from asset metadata in Optimizely Digital Asset Management (DAM). Optimizely lets you perform actions like querying for images, videos, renditions, folders, and more.

## 📘Notes

Notes

- The Optimizely DAM integration with CMS requires the following versions:

EPiServer.Cms.Core 12.22.1
EPiServer.Cms.UI 12.32.0
EPiServer.Cms.WelcomeIntegration.UI 2.0.0 or later

- EPiServer.Cms.Core 12.22.1
- EPiServer.Cms.UI 12.32.0
- EPiServer.Cms.WelcomeIntegration.UI 2.0.0 or later

`EPiServer.Cms.Core``EPiServer.Cms.UI``EPiServer.Cms.WelcomeIntegration.UI`## Integrate Optimizely CMP

1. Install or update the EPiServer.Cms.WelcomeIntegration.UI package to version 2.0.0 or later.
C#$ dotnet add package EPiServer.CMS.WelcomeIntegration.UI
1. Install or update EPiServer.Cms.WelcomeIntegration.Graph package to version 2.0.0 or later.
C#$ dotnet add package EPiServer.CMS.WelcomeIntegration.Graph
1. You can customize the integration in the EPiServer\Cms section of application.json:
JavaScript{  
"DAMUi" : {  
 "Enabled"  : true,  
 "Settings" : {  
   "Welcome" : {  
     "IconClass"      : "dijitNoIcon",  
     "AvailableTypes" : "episerver.core.imagedata",  
     "StoreName"      : "episervercmsdamcontentcreation",  
     "Endpoint"       : "https://cmp.optimizely.com",  
     "Path"           : "/cloud/library-picker"  
   }  
 }  
}  
}


IconClass – Choose an icon class. Default: dijitNoIcon.
Availabletypes –  Specify the editor command that is added only if it is (or inherited from) one of the available image types. Default:  episerver.core.imagedata so properties that let you add an image have the new command.
StoreName – Specify the server-side code (with your new store) to add your business logic. Default:  episervercmsdamcontentcreation.
EndPoint – Specify the endpoint to transform the root DAM domain for each environment you have (inte, preprod, or prod). Default: app.welcomesoftware.com.
Path – Specify the path to the DAM library picker.

Install or update the EPiServer.Cms.WelcomeIntegration.UI package to version 2.0.0 or later.

`EPiServer.Cms.WelcomeIntegration.UI````
$ dotnet add package EPiServer.CMS.WelcomeIntegration.UI
```

`$ dotnet add package EPiServer.CMS.WelcomeIntegration.UI`Install or update EPiServer.Cms.WelcomeIntegration.Graph package to version 2.0.0 or later.

`EPiServer.Cms.WelcomeIntegration.Graph````
$ dotnet add package EPiServer.CMS.WelcomeIntegration.Graph
```

`$ dotnet add package EPiServer.CMS.WelcomeIntegration.Graph`You can customize the integration in the EPiServer\Cms section of application.json:

`EPiServer\Cms``application.json````
{  
"DAMUi" : {  
 "Enabled"  : true,  
 "Settings" : {  
   "Welcome" : {  
     "IconClass"      : "dijitNoIcon",  
     "AvailableTypes" : "episerver.core.imagedata",  
     "StoreName"      : "episervercmsdamcontentcreation",  
     "Endpoint"       : "https://cmp.optimizely.com",  
     "Path"           : "/cloud/library-picker"  
   }  
 }  
}  
}
```

`{  
"DAMUi" : {  
 "Enabled"  : true,  
 "Settings" : {  
   "Welcome" : {  
     "IconClass"      : "dijitNoIcon",  
     "AvailableTypes" : "episerver.core.imagedata",  
     "StoreName"      : "episervercmsdamcontentcreation",  
     "Endpoint"       : "https://cmp.optimizely.com",  
     "Path"           : "/cloud/library-picker"  
   }  
 }  
}  
}`- IconClass – Choose an icon class. Default: dijitNoIcon.
- Availabletypes –  Specify the editor command that is added only if it is (or inherited from) one of the available image types. Default:  episerver.core.imagedata so properties that let you add an image have the new command.
- StoreName – Specify the server-side code (with your new store) to add your business logic. Default:  episervercmsdamcontentcreation.
- EndPoint – Specify the endpoint to transform the root DAM domain for each environment you have (inte, preprod, or prod). Default: app.welcomesoftware.com.
- Path – Specify the path to the DAM library picker.

`IconClass``dijitNoIcon``Availabletypes``episerver.core.imagedata``StoreName``episervercmsdamcontentcreation``EndPoint``app.welcomesoftware.com``Path`### Configure optional starting folders

Configuring the starting folders allows lets you launch the Optimizely DAM library picker in a specific folder, determined globally or by the requested asset type.

```
options.GlobalRootFolderGuid = "some-guid";
options.RootFolderForTypes = new Dictionary<string, IEnumerable<Type>> {
  {
    "RootFolder1",
    new Type[] {
      typeof (DAMImageAsset), typeof (DAMVideoAsset)
    }
  },
  {
    "RootFolder2",
    new Type[] {
      typeof (DAMAsset)
    }
  }
};
```

`options.GlobalRootFolderGuid = "some-guid";
options.RootFolderForTypes = new Dictionary<string, IEnumerable<Type>> {
  {
    "RootFolder1",
    new Type[] {
      typeof (DAMImageAsset), typeof (DAMVideoAsset)
    }
  },
  {
    "RootFolder2",
    new Type[] {
      typeof (DAMAsset)
    }
  }
};`The DAMOptions class includes the following properties to configure the root folder GUID and specify types for folders.

`DAMOptions`- GlobalRootFolderGuid – A string that represents the GUID of the global root folder.
- RootFolderForTypes – A dictionary that maps between folder names and types.

`GlobalRootFolderGuid``RootFolderForTypes`## Configure the connection to the REST API

## 📘Prerequisite

Prerequisite

Install Optimizely.Cmp.Client.  REST API lets you track assets and retrieve asset metadata through scheduled jobs. However, you should use Optimizely Graph to retrieve metadata.

`Optimizely.Cmp.Client`See Authenticate – Optimizely Open API uses OAuth 2.0 as its authorization mechanism. Register an OAuth 2.0 app for an Optimizely organization to use the API. When your registration is successful, Optimizely sends you a client_id and a client_secret.

`client_id``client_secret`An optional parameter to the AddDAMUi method lets you provide credentials.

`AddDAMUi````
services
  .AddDAMUi(
    o => o.Enabled = true,
    o => {
      o.ClientId = "YourApplicationClientId";
      o.ClientSecret = "YourApplicationClientSecret";
    }
  );
```

`services
  .AddDAMUi(
    o => o.Enabled = true,
    o => {
      o.ClientId = "YourApplicationClientId";
      o.ClientSecret = "YourApplicationClientSecret";
    }
  );`You can also provide the Client ID and Secret through appsettings.json, as the second parameter in an Options configuration: CmpClientOptions.

`appsettings.json``Options``CmpClientOptions`## 📘Note

Note

Available only in CMS 12, Optimizely supports images, videos and some files, such as PDFs, Word Documents, Excel Spreadsheets, Zip and 7Zip files. In the case of files, an anchor tag is rendered to link to that specific file.

You have the following options to use this feature:

- Use the provided C# service to get the metadata from CMP by injecting the IDAMAssetMetadataService where you want to use it.
The IDAMAssetMetadataService contains one method, GetAssetMetadata(Guid id), which retrieves metadata from CMP using the GUID of a specific asset. This GUID can be found within the information dialog of any asset in CMP.
- Use the HtmlHelper extension method, RenderTagWithMetadata which renders an appropriate HTML tag based on the retrieved asset.
To use it, import @using EPiServer.Cms.WelcomeIntegration.UI.Helpers; inside a .cshtml page of choice, and  use the page model that contains a ContentReference property.
Then, call @await Html.RenderTagWithMetadata(x => x.YourWelcomeContentReference) with an expression that provides a ContentReference. You should link this ContentReference to an asset.
Your page should now render an image, a video, or a link to the supported file with the respective metadata attached to the HTML tag.
- Use the TagHelper called DAMAssetTagHelper, which does the same thing as above but is used differently.
To use it:

Add the tag helper in your \_ViewImports.cshtml file:@addTagHelper \*, EPiServer.Cms.WelcomeIntegration.UI.
Add \<dam-asset content-reference="@Model.YourWelcomeContentReference"/> to your .cshtml page of choice.
Your page should now render an image, a video, or a link to the supported file with the respective metadata attached to the HTML tag.

`IDAMAssetMetadataService``IDAMAssetMetadataService``GetAssetMetadata(Guid id)``HtmlHelper``RenderTagWithMetadata``@using EPiServer.Cms.WelcomeIntegration.UI.Helpers;``ContentReference``@await Html.RenderTagWithMetadata(x => x.YourWelcomeContentReference)``ContentReference``ContentReference``TagHelper``DAMAssetTagHelper`1. Add the tag helper in your \_ViewImports.cshtml file:@addTagHelper \*, EPiServer.Cms.WelcomeIntegration.UI.
1. Add \<dam-asset content-reference="@Model.YourWelcomeContentReference"/> to your .cshtml page of choice.
Your page should now render an image, a video, or a link to the supported file with the respective metadata attached to the HTML tag.

`\_ViewImports.cshtml file:@addTagHelper \*, EPiServer.Cms.WelcomeIntegration.UI``\<dam-asset content-reference="@Model.YourWelcomeContentReference"/>`The following example shows HtmlHelper and TagHelper on Alloy site:

`HtmlHelper``TagHelper````
@using EPiServer.Cms.WelcomeIntegration.UI.Helpers;
@model PageViewModel<StandardPage>
  
  Using HtmlHelper
  @await Html.RenderTagWithMetadata(x => x.CurrentPage.WelcomePageImage)
                                    
  Using TagHelper
  <dam-asset content-reference="@Model.CurrentPage.WelcomePageImage"/>
```

`@using EPiServer.Cms.WelcomeIntegration.UI.Helpers;
@model PageViewModel<StandardPage>
  
  Using HtmlHelper
  @await Html.RenderTagWithMetadata(x => x.CurrentPage.WelcomePageImage)
                                    
  Using TagHelper
  <dam-asset content-reference="@Model.CurrentPage.WelcomePageImage"/>`The result is shown in the following image.



If you cannot use HtmlHelper or TagHelper in some scenarios, you must load the metadata in other contexts. You can use IDAMAssetIdentityResolver and IDAMAssetMetadataService instead, as shown in the following example:

`HtmlHelper``TagHelper``IDAMAssetIdentityResolver``IDAMAssetMetadataService````
public class DamAssetInfoExample {
  private readonly IDAMAssetIdentityResolver _resolver;
  private readonly IDAMAssetMetadataService _service;

  public DamAssetInfoExample(IDAMAssetIdentityResolver resolver, IDAMAssetMetadataService service) {
    _resolver = resolver;
    _service = service;
  }

  /// <summary>
  /// Retrieve asset metadata from CMP
  /// </summary>
  /// <param name="contentReference">Content Reference to an asset in the DAM content provider</param>
  /// <returns></returns>
  public async Task < DamAssetInfo ? > Get(ContentReference contentReference) {
    var asset = _resolver.Get(contentReference);
    var guid = GetAssetGuid(asset);
    if (guid.HasValue) {
      return await _service.GetAssetMetadata(guid.Value);
    }

    return null;
  }

  /// <summary>
  /// Helper to determine if the guid on the asset is an image or a rendition
  /// </summary>
  /// <param name="assetIdentity"></param>
  /// <returns></returns>
  private static Guid ? GetAssetGuid(DAMAssetIdentity assetIdentity) {
    bool TryParseRendition(string id, out Guid ? renditionGuid) {
      renditionGuid = null;
      if (string.IsNullOrWhiteSpace(id)) {
        return false;
      }

      if (Guid.TryParse(id, out
          var guid)) {
        renditionGuid = guid;
        return true;
      }

      return false;
    }
    bool TryParseImage(string id, out Guid ? imageGuid) {
      imageGuid = null;
      if (string.IsNullOrWhiteSpace(id)) {
        return false;
      }

      var decodedId = Encoding.UTF8.GetString(Convert.FromBase64String(id)).Split("=")[1];

      if (Guid.TryParse(decodedId, out
          var guid)) {
        imageGuid = guid;
        return true;
      }

      return false;
    }

    var assetId = assetIdentity.DAMAssetUri.Segments.Last();

    if (TryParseRendition(assetId, out Guid ? renditionGuid)) {
      return renditionGuid.Value;
    }

    if (TryParseImage(assetId, out Guid ? imageGuid)) {
      return imageGuid.Value;
    }

    return null;
  }
}
```

`public class DamAssetInfoExample {
  private readonly IDAMAssetIdentityResolver _resolver;
  private readonly IDAMAssetMetadataService _service;

  public DamAssetInfoExample(IDAMAssetIdentityResolver resolver, IDAMAssetMetadataService service) {
    _resolver = resolver;
    _service = service;
  }

  /// <summary>
  /// Retrieve asset metadata from CMP
  /// </summary>
  /// <param name="contentReference">Content Reference to an asset in the DAM content provider</param>
  /// <returns></returns>
  public async Task < DamAssetInfo ? > Get(ContentReference contentReference) {
    var asset = _resolver.Get(contentReference);
    var guid = GetAssetGuid(asset);
    if (guid.HasValue) {
      return await _service.GetAssetMetadata(guid.Value);
    }

    return null;
  }

  /// <summary>
  /// Helper to determine if the guid on the asset is an image or a rendition
  /// </summary>
  /// <param name="assetIdentity"></param>
  /// <returns></returns>
  private static Guid ? GetAssetGuid(DAMAssetIdentity assetIdentity) {
    bool TryParseRendition(string id, out Guid ? renditionGuid) {
      renditionGuid = null;
      if (string.IsNullOrWhiteSpace(id)) {
        return false;
      }

      if (Guid.TryParse(id, out
          var guid)) {
        renditionGuid = guid;
        return true;
      }

      return false;
    }
    bool TryParseImage(string id, out Guid ? imageGuid) {
      imageGuid = null;
      if (string.IsNullOrWhiteSpace(id)) {
        return false;
      }

      var decodedId = Encoding.UTF8.GetString(Convert.FromBase64String(id)).Split("=")[1];

      if (Guid.TryParse(decodedId, out
          var guid)) {
        imageGuid = guid;
        return true;
      }

      return false;
    }

    var assetId = assetIdentity.DAMAssetUri.Segments.Last();

    if (TryParseRendition(assetId, out Guid ? renditionGuid)) {
      return renditionGuid.Value;
    }

    if (TryParseImage(assetId, out Guid ? imageGuid)) {
      return imageGuid.Value;
    }

    return null;
  }
}`## Configure security headers

If your site uses content security policy (CSP) headers, ensure that https://app.welcomesoftware.com is included to prevent errors in the CMS UI when selecting assets.

`https://app.welcomesoftware.com`## Integrate Optimizely Graph

## 📘Notes

Notes

- The integration requires EPiServer.Cms.WelcomeIntegration.Graph 2.0.0 or later.
- Starting November 2024, you should use the Optimizely Graph-supported version of this integration for optimal performance.
- Starting December 2024, the Optimizely.Graph.Client 1.4.0 release introduced TransformActionBehaviour that lets you query both CMS and DAM in the same scope using different SingleKey.
- Content in CMS and assets in DAM each have separate indexes that must be queried using a separate SingleKey.
- CMP lets you index DAM assets into Optimizely Graph. Go to Settings \ Organization \ Misc and click on Enable & Sync for DAM. After the sync has completed, a URL with the SingleKey displays.

`EPiServer.Cms.WelcomeIntegration.Graph``Optimizely.Graph.Client``TransformActionBehaviour``SingleKey``SingleKey``Settings \ Organization \ Misc``Enable & Sync``SingleKey`1. Install or update the EPiServer.Cms.WelcomeIntegration.UI package to version 2.0.0 or later.
C#$ dotnet add package EPiServer.CMS.WelcomeIntegration.UI
1. Install or update EPiServer.Cms.WelcomeIntegration.Graph package to version 2.0.0 or later.
C#$ dotnet add package EPiServer.CMS.WelcomeIntegration.Graph
1. Add the following calls to Startup.cs.
C#services.AddDAMUi();
services.AddDAMGraphIntegration();
1. If you do not already have a DAM-to-Graph integration, then (in CMP) go to your avatar > Organization > Misc. tab. 


Scroll to the bottom of the Misc. tab and click Enable & Sync.

📘NoteTime for the first sync depends on the number of assets being synced (but the URL will be immediately available).


After the sync completes, the button is replaced with a URL that you need to configure CMS (similar to https://cg.optimizely.com/app/graphiql?auth=SINGLE_KEY in the following image).
1. Add the following configuration in appsettings.json. You can keep the AppKey, Secret and SingleKey as dummy values because they are not used by the DAM integration. If you already have Optimizely Graph for CMS configured, leave the values as-is.
JSON"Optimizely": {  
  "ContentGraph": {  
    "GatewayAddress": "https://cg.optimizely.com",  
    "AppKey": "APPKEY",  
    "Secret": "SECRET",
    "SingleKey": "SINGLE_KEY",
    "TransformActionBehaviour": "Clone"
  }  
}
1. Configure TransformActionBehaviour to Clone if you plan on using Optimizely Graph-indexed content from CMS and indexed assets from DAM. If you use both sources, the SingleKey differs between them, and you need to clone the configuration. If CMS content is not indexed or queried, then there is no need for this.
1. The CMP+Graph integration uses a different schema and a separate SingleKey. Configure the following code in appsettings.json.
JSON"EPiServer": {  
  "Cms": {  
    "CMPGraph": {  
       "SingleKey": "SINGLE_KEY"  
    }  
  }  
}

Or in Startup.cs.
C#services.Configure<CMPGraphOptions>(options => {  
  options.SingleKey = "SINGLE_KEY";  
});

📘NoteIf your DAM instance is Optimizely Graph-enabled, you can find the key on the Misc tab under the Organization settings in CMP. The Single Key is the value of the auth query parameter of the URL listed under Content Graph Settings/DAM.If you do not see Content Graph Settings, contact Optimizely Support to enable it. Provide the name and SSO ID for your instance (you can find the SSO ID under the General tab of the Organization settings.

Install or update the EPiServer.Cms.WelcomeIntegration.UI package to version 2.0.0 or later.

`EPiServer.Cms.WelcomeIntegration.UI````
$ dotnet add package EPiServer.CMS.WelcomeIntegration.UI
```

`$ dotnet add package EPiServer.CMS.WelcomeIntegration.UI`Install or update EPiServer.Cms.WelcomeIntegration.Graph package to version 2.0.0 or later.

`EPiServer.Cms.WelcomeIntegration.Graph````
$ dotnet add package EPiServer.CMS.WelcomeIntegration.Graph
```

`$ dotnet add package EPiServer.CMS.WelcomeIntegration.Graph`Add the following calls to Startup.cs.

`Startup.cs````
services.AddDAMUi();
services.AddDAMGraphIntegration();
```

`services.AddDAMUi();
services.AddDAMGraphIntegration();`If you do not already have a DAM-to-Graph integration, then (in CMP) go to your avatar > Organization > Misc. tab.

1. Scroll to the bottom of the Misc. tab and click Enable & Sync.

📘NoteTime for the first sync depends on the number of assets being synced (but the URL will be immediately available).
1. After the sync completes, the button is replaced with a URL that you need to configure CMS (similar to https://cg.optimizely.com/app/graphiql?auth=SINGLE_KEY in the following image).

Scroll to the bottom of the Misc. tab and click Enable & Sync.

## 📘Note

Note

Time for the first sync depends on the number of assets being synced (but the URL will be immediately available).

After the sync completes, the button is replaced with a URL that you need to configure CMS (similar to https://cg.optimizely.com/app/graphiql?auth=SINGLE_KEY in the following image).

`https://cg.optimizely.com/app/graphiql?auth=SINGLE_KEY`Add the following configuration in appsettings.json. You can keep the AppKey, Secret and SingleKey as dummy values because they are not used by the DAM integration. If you already have Optimizely Graph for CMS configured, leave the values as-is.

`appsettings.json``AppKey``Secret``SingleKey````
"Optimizely": {  
  "ContentGraph": {  
    "GatewayAddress": "https://cg.optimizely.com",  
    "AppKey": "APPKEY",  
    "Secret": "SECRET",
    "SingleKey": "SINGLE_KEY",
    "TransformActionBehaviour": "Clone"
  }  
}
```

`"Optimizely": {  
  "ContentGraph": {  
    "GatewayAddress": "https://cg.optimizely.com",  
    "AppKey": "APPKEY",  
    "Secret": "SECRET",
    "SingleKey": "SINGLE_KEY",
    "TransformActionBehaviour": "Clone"
  }  
}`Configure TransformActionBehaviour to Clone if you plan on using Optimizely Graph-indexed content from CMS and indexed assets from DAM. If you use both sources, the SingleKey differs between them, and you need to clone the configuration. If CMS content is not indexed or queried, then there is no need for this.

`TransformActionBehaviour``Clone``SingleKey`The CMP+Graph integration uses a different schema and a separate SingleKey. Configure the following code in appsettings.json.

`SingleKey``appsettings.json````
"EPiServer": {  
  "Cms": {  
    "CMPGraph": {  
       "SingleKey": "SINGLE_KEY"  
    }  
  }  
}
```

`"EPiServer": {  
  "Cms": {  
    "CMPGraph": {  
       "SingleKey": "SINGLE_KEY"  
    }  
  }  
}`Or in Startup.cs.

`Startup.cs````
services.Configure<CMPGraphOptions>(options => {  
  options.SingleKey = "SINGLE_KEY";  
});
```

`services.Configure<CMPGraphOptions>(options => {  
  options.SingleKey = "SINGLE_KEY";  
});`## 📘Note

Note

If your DAM instance is Optimizely Graph-enabled, you can find the key on the Misc tab under the Organization settings in CMP. The Single Key is the value of the auth query parameter of the URL listed under Content Graph Settings/DAM.

`auth`

If you do not see Content Graph Settings, contact Optimizely Support to enable it. Provide the name and SSO ID for your instance (you can find the SSO ID under the General tab of the Organization settings.

## Use Optimizely DAM to render assets

Optimizely DAM integration can render HTML tags (like <img>) through information from Optimizely services or by querying Optimizely Graph. This is the simplest approach and involves using the TagHelper and HtmlHelper. When the Optimizely Graph integration is configured, the helpers are powered by Optimizely Graph.

`<img>``TagHelper``HtmlHelper`### Retrieve asset data with IDAMAssetMetadataService

The GetAssetMetadatamethod on IDAMAssetMetadataServicelets you retrieve the latest metadata. Query the services using the identifier of the asset, which you can retrieve in a CMS context using the IDAMAssetMetadataService to get the DAM asset identity.

`GetAssetMetadata``IDAMAssetMetadataService``IDAMAssetMetadataService`## Query Optimizely Graph data

The CMS+DAM integration queries Optimizely Graph for metadata automatically, and you do not need to understand the schema or create your own GraphQL queries to use it. However, you have access to Optimizely Graph and can query it using your favorite GraphQL client.

The following example lists images with a public Url in the folder Hotels. Assets from Optimizely DAM are indexed in a separate index from CMS content. The following example query can only be used with the correct SingleKey as previously described.

`Url``Hotels``SingleKey`## Scheduled jobs for CMS and DAM integration

The integration relies on two scheduled jobs to maintain data consistency in the integration between CMS and DAM.

- Optimizely DAM assets metadata maintenance – Syncs the metadata from DAM to CMS each time it is executed. CMS maintains a persistent cache of DAM asset metadata such as alternate text for an image to deliver consistent performance. Execute this job to avoid inconsistencies in metadata, such as alt text or SEO URLs.
📘NoteAn asset is referenced from CMS the first time and then the metadata is synced at the moment of publishing the content that references the assets.
- Optimizely DAM Tracking Assets  – Tracks asset usage in asset lineage and finds all references to DAM assets in published content in CMS. The job also reports the URL to those content instances to the DAM. After the job is completed, view active references in published content  under the header asset usage. Execute this job to avoid inconsistencies in asset usage.

## 📘Note

Note

An asset is referenced from CMS the first time and then the metadata is synced at the moment of publishing the content that references the assets.

## Related topics

- Optimizely DAM Asset Picker
- Configuration
- Cms section

## 📘Looking for installation on CMS 11?

Looking for installation on CMS 11?

See Install the Optimizely DAM Asset Picker (for CMS 11).

Updated 12 days ago

