.class public Lcom/honeyspace/transition/utils/ReleaseCheck;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private afterApplyCallback:Ljava/lang/Runnable;

.field private canRelease:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic a(Ljava/lang/Runnable;Ljava/lang/Runnable;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/honeyspace/transition/utils/ReleaseCheck;->addOnSafeToReleaseCallback$lambda$0(Ljava/lang/Runnable;Ljava/lang/Runnable;)V

    return-void
.end method

.method private static final addOnSafeToReleaseCallback$lambda$0(Ljava/lang/Runnable;Ljava/lang/Runnable;)V
    .locals 1

    const-string v0, "$callback"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$oldCallback"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method


# virtual methods
.method public final addOnSafeToReleaseCallback(Ljava/lang/Runnable;)V
    .locals 3

    const-string v0, "callback"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/honeyspace/transition/utils/ReleaseCheck;->canRelease:Z

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    goto :goto_1

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/transition/utils/ReleaseCheck;->afterApplyCallback:Ljava/lang/Runnable;

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    new-instance v1, Lf/e;

    const/16 v2, 0x17

    invoke-direct {v1, v2, p1, v0}, Lf/e;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    move-object p1, v1

    :goto_0
    iput-object p1, p0, Lcom/honeyspace/transition/utils/ReleaseCheck;->afterApplyCallback:Ljava/lang/Runnable;

    :goto_1
    return-void
.end method

.method public final getCanRelease()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/transition/utils/ReleaseCheck;->canRelease:Z

    return p0
.end method

.method public final setCanRelease(Z)V
    .locals 1

    iput-boolean p1, p0, Lcom/honeyspace/transition/utils/ReleaseCheck;->canRelease:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/honeyspace/transition/utils/ReleaseCheck;->afterApplyCallback:Ljava/lang/Runnable;

    if-eqz p1, :cond_0

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/honeyspace/transition/utils/ReleaseCheck;->afterApplyCallback:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method
