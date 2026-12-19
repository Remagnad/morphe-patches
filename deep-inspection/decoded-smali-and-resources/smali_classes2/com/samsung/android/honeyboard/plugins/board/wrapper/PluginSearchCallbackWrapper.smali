.class public Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginSearchCallbackWrapper;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/samsung/android/honeyboard/plugins/board/PluginSearchCallback;


# instance fields
.field private final mApiVersionMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/reflect/Method;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final mBase:Lcom/samsung/android/honeyboard/plugins/board/PluginSearchCallback;


# direct methods
.method public constructor <init>(Lcom/samsung/android/honeyboard/plugins/board/PluginSearchCallback;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginSearchCallbackWrapper;->mApiVersionMap:Ljava/util/Map;

    iput-object p1, p0, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginSearchCallbackWrapper;->mBase:Lcom/samsung/android/honeyboard/plugins/board/PluginSearchCallback;

    return-void
.end method

.method private getSinceVersion(Ljava/lang/reflect/Method;)I
    .locals 2

    iget-object v0, p0, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginSearchCallbackWrapper;->mApiVersionMap:Ljava/util/Map;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-lez v1, :cond_0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    :cond_0
    const-class v0, Lcom/samsung/android/honeyboard/plugins/annotations/Since;

    invoke-virtual {p1, v0}, Ljava/lang/reflect/AccessibleObject;->getDeclaredAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v0

    check-cast v0, Lcom/samsung/android/honeyboard/plugins/annotations/Since;

    if-eqz v0, :cond_1

    iget-object p0, p0, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginSearchCallbackWrapper;->mApiVersionMap:Ljava/util/Map;

    invoke-interface {v0}, Lcom/samsung/android/honeyboard/plugins/annotations/Since;->value()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-interface {v0}, Lcom/samsung/android/honeyboard/plugins/annotations/Since;->value()I

    move-result p0

    return p0

    :cond_1
    const/4 p0, -0x1

    return p0
.end method

.method private predicate(I)Z
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginSearchCallbackWrapper;->mBase:Lcom/samsung/android/honeyboard/plugins/board/PluginSearchCallback;

    invoke-interface {p0}, Lcom/samsung/android/honeyboard/plugins/board/PluginSearchCallback;->getApiVersion()I

    move-result p0

    if-gt p1, p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method


# virtual methods
.method public getApiVersion()I
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginSearchCallbackWrapper;->mBase:Lcom/samsung/android/honeyboard/plugins/board/PluginSearchCallback;

    invoke-interface {p0}, Lcom/samsung/android/honeyboard/plugins/board/PluginSearchCallback;->getApiVersion()I

    move-result p0

    return p0
.end method

.method public responseSearchKeywords(Ljava/util/List;Landroid/os/Bundle;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Landroid/os/Bundle;",
            ")V"
        }
    .end annotation

    iget-object p0, p0, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginSearchCallbackWrapper;->mBase:Lcom/samsung/android/honeyboard/plugins/board/PluginSearchCallback;

    invoke-interface {p0, p1, p2}, Lcom/samsung/android/honeyboard/plugins/board/PluginSearchCallback;->responseSearchKeywords(Ljava/util/List;Landroid/os/Bundle;)V

    return-void
.end method

.method public responseSearchPreview(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginSearchCallbackWrapper;->mBase:Lcom/samsung/android/honeyboard/plugins/board/PluginSearchCallback;

    invoke-interface {p0, p1, p2}, Lcom/samsung/android/honeyboard/plugins/board/PluginSearchCallback;->responseSearchPreview(Landroid/view/View;Landroid/os/Bundle;)V

    return-void
.end method
