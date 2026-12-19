.class public final Lcom/honeyspace/search/plugin/honeyboard/imageloader/UriLoaderIcon;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/search/plugin/honeyboard/imageloader/LoaderIcon;


# instance fields
.field private final mimeType:Ljava/lang/String;

.field private final uri:Landroid/net/Uri;


# direct methods
.method public constructor <init>(Landroid/net/Uri;Ljava/lang/String;)V
    .locals 1

    const-string v0, "uri"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/UriLoaderIcon;->uri:Landroid/net/Uri;

    iput-object p2, p0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/UriLoaderIcon;->mimeType:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getDrawable(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
    .locals 3

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory;

    invoke-direct {v0}, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory;-><init>()V

    iget-object v1, p0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/UriLoaderIcon;->uri:Landroid/net/Uri;

    iget-object v2, p0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/UriLoaderIcon;->mimeType:Ljava/lang/String;

    invoke-virtual {v0, p1, v1, v2}, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory;->get(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;)Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformer;

    move-result-object v0

    iget-object p0, p0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/UriLoaderIcon;->uri:Landroid/net/Uri;

    invoke-interface {v0, p1, p0}, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformer;->transformer(Landroid/content/Context;Landroid/net/Uri;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0
.end method

.method public final getMimeType()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/UriLoaderIcon;->mimeType:Ljava/lang/String;

    return-object p0
.end method

.method public getUid()Ljava/lang/String;
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/UriLoaderIcon;->uri:Landroid/net/Uri;

    iget-object p0, p0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/UriLoaderIcon;->mimeType:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " mimeType="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final getUri()Landroid/net/Uri;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/UriLoaderIcon;->uri:Landroid/net/Uri;

    return-object p0
.end method
