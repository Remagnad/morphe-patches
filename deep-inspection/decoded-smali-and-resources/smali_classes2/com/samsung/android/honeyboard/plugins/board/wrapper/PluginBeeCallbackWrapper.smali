.class public Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBeeCallbackWrapper;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/samsung/android/honeyboard/plugins/board/PluginBeeCallback;


# static fields
.field private static final TAG:Ljava/lang/String; = "PluginBeeCallbackWrapper"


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

.field private final mBase:Lcom/samsung/android/honeyboard/plugins/board/PluginBeeCallback;


# direct methods
.method public constructor <init>(Lcom/samsung/android/honeyboard/plugins/board/PluginBeeCallback;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBeeCallbackWrapper;->mApiVersionMap:Ljava/util/Map;

    iput-object p1, p0, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBeeCallbackWrapper;->mBase:Lcom/samsung/android/honeyboard/plugins/board/PluginBeeCallback;

    return-void
.end method

.method private varargs getMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/reflect/Method;"
        }
    .end annotation

    :try_start_0
    invoke-virtual {p1, p2, p3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private getSinceVersion(Ljava/lang/reflect/Method;)I
    .locals 2

    iget-object v0, p0, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBeeCallbackWrapper;->mApiVersionMap:Ljava/util/Map;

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

    iget-object p0, p0, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBeeCallbackWrapper;->mApiVersionMap:Ljava/util/Map;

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

    iget-object p0, p0, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBeeCallbackWrapper;->mBase:Lcom/samsung/android/honeyboard/plugins/board/PluginBeeCallback;

    invoke-interface {p0}, Lcom/samsung/android/honeyboard/plugins/board/PluginBeeCallback;->getApiVersion()I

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
.method public addShortCut(Ljava/lang/String;Lcom/samsung/android/honeyboard/plugins/board/PluginBeeInfo;)V
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBeeCallbackWrapper;->mBase:Lcom/samsung/android/honeyboard/plugins/board/PluginBeeCallback;

    invoke-interface {p0, p1, p2}, Lcom/samsung/android/honeyboard/plugins/board/PluginBeeCallback;->addShortCut(Ljava/lang/String;Lcom/samsung/android/honeyboard/plugins/board/PluginBeeInfo;)V

    return-void
.end method

.method public getApiVersion()I
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBeeCallbackWrapper;->mBase:Lcom/samsung/android/honeyboard/plugins/board/PluginBeeCallback;

    invoke-interface {p0}, Lcom/samsung/android/honeyboard/plugins/board/PluginBeeCallback;->getApiVersion()I

    move-result p0

    return p0
.end method

.method public removeShortCut(Ljava/lang/String;)V
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBeeCallbackWrapper;->mBase:Lcom/samsung/android/honeyboard/plugins/board/PluginBeeCallback;

    invoke-interface {p0, p1}, Lcom/samsung/android/honeyboard/plugins/board/PluginBeeCallback;->removeShortCut(Ljava/lang/String;)V

    return-void
.end method

.method public sendExtraData(Landroid/os/Bundle;)Landroid/os/Bundle;
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBeeCallbackWrapper;->mBase:Lcom/samsung/android/honeyboard/plugins/board/PluginBeeCallback;

    invoke-interface {p0, p1}, Lcom/samsung/android/honeyboard/plugins/board/PluginBeeCallback;->sendExtraData(Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object p0

    return-object p0
.end method

.method public showBadge()V
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBeeCallbackWrapper;->mBase:Lcom/samsung/android/honeyboard/plugins/board/PluginBeeCallback;

    invoke-interface {p0}, Lcom/samsung/android/honeyboard/plugins/board/PluginBeeCallback;->showBadge()V

    return-void
.end method

.method public showToolTip(Ljava/lang/String;)V
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBeeCallbackWrapper;->mBase:Lcom/samsung/android/honeyboard/plugins/board/PluginBeeCallback;

    invoke-interface {p0, p1}, Lcom/samsung/android/honeyboard/plugins/board/PluginBeeCallback;->showToolTip(Ljava/lang/String;)V

    return-void
.end method

.method public updateBeeInfo(Lcom/samsung/android/honeyboard/plugins/board/PluginBeeInfo;Ljava/lang/String;)V
    .locals 4

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Class;

    const/4 v1, 0x0

    const-class v2, Lcom/samsung/android/honeyboard/plugins/board/PluginBeeInfo;

    aput-object v2, v0, v1

    const-class v1, Ljava/lang/String;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const-class v1, Lcom/samsung/android/honeyboard/plugins/board/PluginBeeCallback;

    const-string v3, "updateBeeInfo"

    invoke-direct {p0, v1, v3, v0}, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBeeCallbackWrapper;->getMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    if-nez v0, :cond_0

    sget-object p0, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBeeCallbackWrapper;->TAG:Ljava/lang/String;

    const-string p1, "updateBeeInfo: cannot find method(updateBeeInfo)"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    invoke-direct {p0, v0}, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBeeCallbackWrapper;->getSinceVersion(Ljava/lang/reflect/Method;)I

    move-result v0

    iget-object v1, p0, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBeeCallbackWrapper;->mBase:Lcom/samsung/android/honeyboard/plugins/board/PluginBeeCallback;

    invoke-interface {v1}, Lcom/samsung/android/honeyboard/plugins/board/PluginBeeCallback;->getApiVersion()I

    move-result v1

    if-le v1, v2, :cond_1

    invoke-direct {p0, v0}, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBeeCallbackWrapper;->predicate(I)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object p0, p0, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBeeCallbackWrapper;->mBase:Lcom/samsung/android/honeyboard/plugins/board/PluginBeeCallback;

    invoke-interface {p0, p1, p2}, Lcom/samsung/android/honeyboard/plugins/board/PluginBeeCallback;->updateBeeInfo(Lcom/samsung/android/honeyboard/plugins/board/PluginBeeInfo;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    sget-object p1, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBeeCallbackWrapper;->TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "updateBeeInfo is ignored, reason is callback api version = "

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBeeCallbackWrapper;->mBase:Lcom/samsung/android/honeyboard/plugins/board/PluginBeeCallback;

    invoke-interface {p0}, Lcom/samsung/android/honeyboard/plugins/board/PluginBeeCallback;->getApiVersion()I

    move-result p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ", lib api version = "

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method
