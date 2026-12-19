.class public final Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;,
        Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$WhenMappings;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final getSchemeType(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;)Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;
    .locals 2

    invoke-virtual {p2}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_c

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    sparse-switch v1, :sswitch_data_0

    goto/16 :goto_4

    :sswitch_0
    const-string v1, "content"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    goto :goto_0

    :sswitch_1
    const-string p0, "https"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    goto/16 :goto_4

    :sswitch_2
    const-string p0, "http"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    goto/16 :goto_4

    :cond_0
    sget-object p0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;->HTTP:Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;

    return-object p0

    :sswitch_3
    const-string v1, "file"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_4

    :cond_1
    :goto_0
    if-nez p3, :cond_2

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory;->getType(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p3

    :cond_2
    const/4 p0, 0x0

    if-eqz p3, :cond_4

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result p1

    if-nez p1, :cond_3

    goto :goto_1

    :cond_3
    move p1, p0

    goto :goto_2

    :cond_4
    :goto_1
    const/4 p1, 0x1

    :goto_2
    if-eqz p1, :cond_5

    sget-object p0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;->CONTENT_UNKNOWN:Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;

    return-object p0

    :cond_5
    const-string p1, "image/"

    invoke-static {p3, p1}, Ldn/n;->F0(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_6

    sget-object p0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;->CONTENT_IMAGE:Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;

    return-object p0

    :cond_6
    const-string p1, "video/"

    invoke-static {p3, p1}, Ldn/n;->F0(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_7

    sget-object p0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;->CONTENT_VIDEO:Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;

    return-object p0

    :cond_7
    const-string p1, "application/vnd.android.package-archive"

    invoke-static {p3, p1, p0}, Ldn/n;->h0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result p0

    if-nez p0, :cond_9

    const-string p0, "application/apk"

    invoke-virtual {p3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_8

    goto :goto_3

    :cond_8
    sget-object p0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;->CONTENT_UNKNOWN:Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;

    return-object p0

    :cond_9
    :goto_3
    sget-object p0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;->CONTENT_APK:Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;

    return-object p0

    :sswitch_4
    const-string p0, "data"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_a

    goto :goto_4

    :cond_a
    sget-object p0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;->DATA:Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;

    return-object p0

    :sswitch_5
    const-string p0, "android.resource"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_b

    goto :goto_4

    :cond_b
    sget-object p0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;->ANDROID_RESOURCE:Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;

    return-object p0

    :cond_c
    :goto_4
    sget-object p0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;->UNKNOWN:Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;

    return-object p0

    :sswitch_data_0
    .sparse-switch
        -0x15fbb353 -> :sswitch_5
        0x2eefaa -> :sswitch_4
        0x2ff57c -> :sswitch_3
        0x310888 -> :sswitch_2
        0x5f008eb -> :sswitch_1
        0x38b73479 -> :sswitch_0
    .end sparse-switch
.end method

.method private final getType(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;
    .locals 2

    invoke-virtual {p2}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_1

    const-string v0, "file"

    invoke-virtual {p2}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance p1, Ljava/io/File;

    invoke-direct {p1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/webkit/MimeTypeMap;->getFileExtensionFromUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {}, Landroid/webkit/MimeTypeMap;->getSingleton()Landroid/webkit/MimeTypeMap;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/webkit/MimeTypeMap;->getMimeTypeFromExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_0

    const-string p2, "apk"

    invoke-virtual {p0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const-string p1, "application/vnd.android.package-archive"

    :cond_0
    return-object p1

    :cond_1
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-virtual {p0, p2}, Landroid/content/ContentResolver;->getType(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final get(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;)Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformer;
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "uri"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory;->getSchemeType(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;)Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$SCHEME_TYPE;

    move-result-object p0

    sget-object p1, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/DrawableTransformerFactory$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    move-result p0

    aget p0, p1, p0

    const/4 p1, 0x1

    if-eq p0, p1, :cond_3

    const/4 p1, 0x2

    if-eq p0, p1, :cond_2

    const/4 p1, 0x3

    if-eq p0, p1, :cond_1

    const/4 p1, 0x4

    if-eq p0, p1, :cond_0

    new-instance p0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/ImageUriTransformer;

    invoke-direct {p0}, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/ImageUriTransformer;-><init>()V

    goto :goto_0

    :cond_0
    new-instance p0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/VideoUriTransformer;

    invoke-direct {p0}, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/VideoUriTransformer;-><init>()V

    goto :goto_0

    :cond_1
    new-instance p0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/HttpTransformer;

    invoke-direct {p0}, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/HttpTransformer;-><init>()V

    goto :goto_0

    :cond_2
    new-instance p0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/ApkFileTransformer;

    invoke-direct {p0}, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/ApkFileTransformer;-><init>()V

    goto :goto_0

    :cond_3
    new-instance p0, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/AndroidResourcesTransformer;

    invoke-direct {p0}, Lcom/honeyspace/search/plugin/honeyboard/imageloader/transformer/AndroidResourcesTransformer;-><init>()V

    :goto_0
    return-object p0
.end method
