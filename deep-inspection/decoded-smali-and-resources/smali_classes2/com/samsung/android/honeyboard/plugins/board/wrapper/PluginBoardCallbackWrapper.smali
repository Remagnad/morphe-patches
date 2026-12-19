.class public Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBoardCallbackWrapper;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;


# static fields
.field private static final TAG:Ljava/lang/String; = "PluginBoardCallbackWrapper"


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

.field private final mBase:Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;


# direct methods
.method public constructor <init>(Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBoardCallbackWrapper;->mApiVersionMap:Ljava/util/Map;

    iput-object p1, p0, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBoardCallbackWrapper;->mBase:Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;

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

    iget-object v0, p0, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBoardCallbackWrapper;->mApiVersionMap:Ljava/util/Map;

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

    iget-object p0, p0, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBoardCallbackWrapper;->mApiVersionMap:Ljava/util/Map;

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

    iget-object p0, p0, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBoardCallbackWrapper;->mBase:Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;

    invoke-interface {p0}, Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;->getApiVersion()I

    move-result p0

    if-gt p1, p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private printMismatchApiVersionLog(Ljava/lang/String;I)V
    .locals 3

    sget-object v0, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBoardCallbackWrapper;->TAG:Ljava/lang/String;

    const-string v1, ""

    const-string v2, " is ignored, reason is callback api version = "

    invoke-static {v1, p1, v2}, Landroid/support/v4/media/e;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object p0, p0, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBoardCallbackWrapper;->mBase:Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;

    invoke-interface {p0}, Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;->getApiVersion()I

    move-result p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ", lib api version = "

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method


# virtual methods
.method public varargs checkPermissions([Ljava/lang/String;)Z
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBoardCallbackWrapper;->mBase:Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;

    invoke-interface {p0, p1}, Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;->checkPermissions([Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public commitContentUri(Landroid/net/Uri;Ljava/lang/String;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBoardCallbackWrapper;->mBase:Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;

    invoke-interface {p0, p1, p2}, Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;->commitContentUri(Landroid/net/Uri;Ljava/lang/String;)V

    return-void
.end method

.method public commitContentUri(Landroid/net/Uri;Ljava/lang/String;Lcom/samsung/android/honeyboard/plugins/common/FileTransformation;Landroid/os/PersistableBundle;)V
    .locals 0

    .line 2
    iget-object p0, p0, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBoardCallbackWrapper;->mBase:Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;

    invoke-interface {p0, p1, p2, p3, p4}, Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;->commitContentUri(Landroid/net/Uri;Ljava/lang/String;Lcom/samsung/android/honeyboard/plugins/common/FileTransformation;Landroid/os/PersistableBundle;)V

    return-void
.end method

.method public commitText(Ljava/lang/String;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBoardCallbackWrapper;->mBase:Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;

    invoke-interface {p0, p1}, Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;->commitText(Ljava/lang/String;)V

    return-void
.end method

.method public commitText(Ljava/lang/String;Landroid/os/PersistableBundle;)V
    .locals 3

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Class;

    const/4 v1, 0x0

    .line 2
    const-class v2, Ljava/lang/String;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-class v2, Landroid/os/PersistableBundle;

    aput-object v2, v0, v1

    const-class v1, Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;

    const-string v2, "commitText"

    invoke-direct {p0, v1, v2, v0}, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBoardCallbackWrapper;->getMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    if-nez v0, :cond_0

    .line 3
    sget-object p0, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBoardCallbackWrapper;->TAG:Ljava/lang/String;

    const-string p1, "cannot find method(commitText)"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 4
    :cond_0
    invoke-direct {p0, v0}, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBoardCallbackWrapper;->getSinceVersion(Ljava/lang/reflect/Method;)I

    move-result v0

    .line 5
    invoke-direct {p0, v0}, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBoardCallbackWrapper;->predicate(I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 6
    iget-object p0, p0, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBoardCallbackWrapper;->mBase:Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;

    invoke-interface {p0, p1, p2}, Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;->commitText(Ljava/lang/String;Landroid/os/PersistableBundle;)V

    goto :goto_0

    .line 7
    :cond_1
    iget-object p0, p0, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBoardCallbackWrapper;->mBase:Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;

    invoke-interface {p0, p1}, Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;->commitText(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public getApiVersion()I
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBoardCallbackWrapper;->mBase:Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;

    invoke-interface {p0}, Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;->getApiVersion()I

    move-result p0

    return p0
.end method

.method public getBackspaceRepeatInterval()I
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBoardCallbackWrapper;->mBase:Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;

    invoke-interface {p0}, Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;->getBackspaceRepeatInterval()I

    move-result p0

    return p0
.end method

.method public longPressBackspaceKey()V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    iget-object p0, p0, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBoardCallbackWrapper;->mBase:Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;

    invoke-interface {p0}, Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;->longPressBackspaceKey()V

    return-void
.end method

.method public performBackspaceAction(I)V
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBoardCallbackWrapper;->mBase:Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;

    invoke-interface {p0, p1}, Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;->performBackspaceAction(I)V

    return-void
.end method

.method public performEditorAction()V
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBoardCallbackWrapper;->mBase:Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;

    invoke-interface {p0}, Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;->performEditorAction()V

    return-void
.end method

.method public playTouchFeedback()V
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBoardCallbackWrapper;->mBase:Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;

    invoke-interface {p0}, Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;->playTouchFeedback()V

    return-void
.end method

.method public pressBackspaceKey()V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    iget-object p0, p0, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBoardCallbackWrapper;->mBase:Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;

    invoke-interface {p0}, Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;->pressBackspaceKey()V

    return-void
.end method

.method public resizeBoardView(I)V
    .locals 3

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Class;

    const/4 v1, 0x0

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v2, v0, v1

    const-class v1, Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;

    const-string v2, "resizeBoardView"

    invoke-direct {p0, v1, v2, v0}, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBoardCallbackWrapper;->getMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    if-nez v0, :cond_0

    sget-object p0, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBoardCallbackWrapper;->TAG:Ljava/lang/String;

    const-string p1, "cannot find method(resizeBoardView)"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    invoke-direct {p0, v0}, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBoardCallbackWrapper;->getSinceVersion(Ljava/lang/reflect/Method;)I

    move-result v0

    invoke-direct {p0, v0}, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBoardCallbackWrapper;->predicate(I)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object p0, p0, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBoardCallbackWrapper;->mBase:Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;

    invoke-interface {p0, p1}, Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;->resizeBoardView(I)V

    goto :goto_0

    :cond_1
    invoke-direct {p0, v2, v0}, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBoardCallbackWrapper;->printMismatchApiVersionLog(Ljava/lang/String;I)V

    :goto_0
    return-void
.end method

.method public sendExtraData(Landroid/os/Bundle;)Landroid/os/Bundle;
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBoardCallbackWrapper;->mBase:Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;

    invoke-interface {p0, p1}, Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;->sendExtraData(Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object p0

    return-object p0
.end method

.method public sendLog(Ljava/util/Map;Landroid/os/Bundle;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Landroid/os/Bundle;",
            ")V"
        }
    .end annotation

    iget-object p0, p0, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBoardCallbackWrapper;->mBase:Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;

    invoke-interface {p0, p1, p2}, Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;->sendLog(Ljava/util/Map;Landroid/os/Bundle;)V

    return-void
.end method

.method public setBackspaceFabVisibility(Z)V
    .locals 3

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Class;

    const/4 v1, 0x0

    sget-object v2, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v2, v0, v1

    const-class v1, Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;

    const-string v2, "setBackspaceFabVisibility"

    invoke-direct {p0, v1, v2, v0}, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBoardCallbackWrapper;->getMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    if-nez v0, :cond_0

    sget-object p0, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBoardCallbackWrapper;->TAG:Ljava/lang/String;

    const-string p1, "cannot find method(setBackspaceFabVisibility)"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    invoke-direct {p0, v0}, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBoardCallbackWrapper;->getSinceVersion(Ljava/lang/reflect/Method;)I

    move-result v0

    invoke-direct {p0, v0}, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBoardCallbackWrapper;->predicate(I)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object p0, p0, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBoardCallbackWrapper;->mBase:Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;

    invoke-interface {p0, p1}, Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;->setBackspaceFabVisibility(Z)V

    goto :goto_0

    :cond_1
    invoke-direct {p0, v2, v0}, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBoardCallbackWrapper;->printMismatchApiVersionLog(Ljava/lang/String;I)V

    :goto_0
    return-void
.end method

.method public startActivityDelegate(Landroid/os/Bundle;)V
    .locals 3

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Class;

    const/4 v1, 0x0

    const-class v2, Landroid/os/Bundle;

    aput-object v2, v0, v1

    const-class v1, Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;

    const-string v2, "startActivityDelegate"

    invoke-direct {p0, v1, v2, v0}, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBoardCallbackWrapper;->getMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    if-nez v0, :cond_0

    sget-object p0, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBoardCallbackWrapper;->TAG:Ljava/lang/String;

    const-string p1, "cannot find method(startActivityDelegate)"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    invoke-direct {p0, v0}, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBoardCallbackWrapper;->getSinceVersion(Ljava/lang/reflect/Method;)I

    move-result v0

    invoke-direct {p0, v0}, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBoardCallbackWrapper;->predicate(I)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object p0, p0, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBoardCallbackWrapper;->mBase:Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;

    invoke-interface {p0, p1}, Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;->startActivityDelegate(Landroid/os/Bundle;)V

    goto :goto_0

    :cond_1
    invoke-direct {p0, v2, v0}, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBoardCallbackWrapper;->printMismatchApiVersionLog(Ljava/lang/String;I)V

    :goto_0
    return-void
.end method

.method public switchToDefaultBoard()V
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBoardCallbackWrapper;->mBase:Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;

    invoke-interface {p0}, Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;->switchToDefaultBoard()V

    return-void
.end method

.method public switchToDefaultViewSize()V
    .locals 3

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Class;

    const-class v1, Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;

    const-string v2, "switchToDefaultViewSize"

    invoke-direct {p0, v1, v2, v0}, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBoardCallbackWrapper;->getMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    if-nez v0, :cond_0

    sget-object p0, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBoardCallbackWrapper;->TAG:Ljava/lang/String;

    const-string v0, "cannot find method(switchToDefaultViewSize)"

    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    invoke-direct {p0, v0}, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBoardCallbackWrapper;->getSinceVersion(Ljava/lang/reflect/Method;)I

    move-result v0

    invoke-direct {p0, v0}, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBoardCallbackWrapper;->predicate(I)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object p0, p0, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBoardCallbackWrapper;->mBase:Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;

    invoke-interface {p0}, Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;->switchToDefaultViewSize()V

    goto :goto_0

    :cond_1
    invoke-direct {p0, v2, v0}, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBoardCallbackWrapper;->printMismatchApiVersionLog(Ljava/lang/String;I)V

    :goto_0
    return-void
.end method

.method public switchToMyBoard()V
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBoardCallbackWrapper;->mBase:Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;

    invoke-interface {p0}, Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;->switchToMyBoard()V

    return-void
.end method

.method public switchToMyExpressionBoard()V
    .locals 3

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Class;

    const-class v1, Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;

    const-string v2, "switchToMyExpressionBoard"

    invoke-direct {p0, v1, v2, v0}, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBoardCallbackWrapper;->getMethod(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    if-nez v0, :cond_0

    sget-object p0, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBoardCallbackWrapper;->TAG:Ljava/lang/String;

    const-string v0, "cannot find method(switchToMyExpressionBoard)"

    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    invoke-direct {p0, v0}, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBoardCallbackWrapper;->getSinceVersion(Ljava/lang/reflect/Method;)I

    move-result v0

    invoke-direct {p0, v0}, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBoardCallbackWrapper;->predicate(I)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object p0, p0, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBoardCallbackWrapper;->mBase:Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;

    invoke-interface {p0}, Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;->switchToMyExpressionBoard()V

    goto :goto_0

    :cond_1
    invoke-direct {p0, v2, v0}, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBoardCallbackWrapper;->printMismatchApiVersionLog(Ljava/lang/String;I)V

    :goto_0
    return-void
.end method

.method public switchToSearchBoard()V
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/honeyboard/plugins/board/wrapper/PluginBoardCallbackWrapper;->mBase:Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;

    invoke-interface {p0}, Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;->switchToSearchBoard()V

    return-void
.end method
