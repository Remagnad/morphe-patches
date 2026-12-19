.class public final Lcom/honeyspace/gesture/keyinject/KeyInjectorImpl;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/gesture/keyinject/KeyInjector;
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field private final tag:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "KeyInjector"

    iput-object v0, p0, Lcom/honeyspace/gesture/keyinject/KeyInjectorImpl;->tag:Ljava/lang/String;

    return-void
.end method

.method private final addSystemHardKeyFlags(I)I
    .locals 0

    or-int/lit8 p0, p1, 0x8

    or-int/lit8 p0, p0, 0x40

    return p0
.end method

.method private final asKeyType(I)Ljava/lang/String;
    .locals 0

    const/4 p0, 0x3

    if-eq p1, p0, :cond_2

    const/4 p0, 0x4

    if-eq p1, p0, :cond_1

    const/16 p0, 0xbb

    if-eq p1, p0, :cond_0

    const-string p0, "UNKNOWN"

    goto :goto_0

    :cond_0
    const-string p0, "RECENT"

    goto :goto_0

    :cond_1
    const-string p0, "BACK"

    goto :goto_0

    :cond_2
    const-string p0, "HOME"

    :goto_0
    return-object p0
.end method

.method private final isLongPress(I)Z
    .locals 0

    and-int/lit16 p0, p1, 0x80

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private final pressKey(II)V
    .locals 9

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "pressKey, "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", displayId = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    move-object v2, p0

    move v3, p1

    move v8, p2

    invoke-direct/range {v2 .. v8}, Lcom/honeyspace/gesture/keyinject/KeyInjectorImpl;->sendEvent(IIIJI)V

    const/4 v4, 0x1

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    invoke-direct/range {v2 .. v8}, Lcom/honeyspace/gesture/keyinject/KeyInjectorImpl;->sendEvent(IIIJI)V

    return-void
.end method

.method private final sendEvent(IIIJI)V
    .locals 14

    move-object v0, p0

    move/from16 v1, p3

    invoke-direct {p0, v1}, Lcom/honeyspace/gesture/keyinject/KeyInjectorImpl;->isLongPress(I)Z

    move-result v7

    new-instance v13, Landroid/view/KeyEvent;

    const/4 v8, 0x0

    const/4 v9, -0x1

    const/4 v10, 0x0

    invoke-direct {p0, v1}, Lcom/honeyspace/gesture/keyinject/KeyInjectorImpl;->addSystemHardKeyFlags(I)I

    move-result v11

    const/16 v12, 0x101

    move-object v0, v13

    move-wide/from16 v1, p4

    move-wide/from16 v3, p4

    move/from16 v5, p2

    move v6, p1

    invoke-direct/range {v0 .. v12}, Landroid/view/KeyEvent;-><init>(JJIIIIIIII)V

    move/from16 v0, p6

    invoke-static {v13, v0}, Lcom/android/systemui/shared/launcher/KeyEventCompat;->setDisplayId(Landroid/view/KeyEvent;I)V

    const/4 v0, 0x0

    invoke-static {v13, v0}, Lcom/android/systemui/shared/launcher/InputManagerCompat;->injectInputEvent(Landroid/view/InputEvent;I)Z

    return-void
.end method

.method private final verifyCaller(I)Z
    .locals 3

    sget-object v0, Lcom/honeyspace/sdk/UserHandleWrapper;->INSTANCE:Lcom/honeyspace/sdk/UserHandleWrapper;

    invoke-static {}, Landroid/os/Binder;->getCallingUserHandle()Landroid/os/UserHandle;

    move-result-object v1

    const-string v2, "getCallingUserHandle()"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/honeyspace/sdk/UserHandleWrapper;->getIdentifier(Landroid/os/UserHandle;)I

    move-result v0

    if-eq v0, p1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "verifyCaller, invalid user: callerId = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", userId = "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/keyinject/KeyInjectorImpl;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public injectKey(III)V
    .locals 3

    invoke-direct {p0, p1}, Lcom/honeyspace/gesture/keyinject/KeyInjectorImpl;->asKeyType(I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "injectKey "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "]"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-direct {p0, p2}, Lcom/honeyspace/gesture/keyinject/KeyInjectorImpl;->verifyCaller(I)Z

    move-result p2

    if-nez p2, :cond_0

    return-void

    :cond_0
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    :try_start_0
    invoke-direct {p0, p1, p3}, Lcom/honeyspace/gesture/keyinject/KeyInjectorImpl;->pressKey(II)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_0
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    throw p0
.end method
