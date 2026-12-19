.class public final Lce/l;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lfe/d;


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Lkotlinx/coroutines/CoroutineDispatcher;

.field public final c:Lg5/d;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineDispatcher;Lg5/d;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "dispatcher"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "recentTasks"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lce/l;->a:Landroid/content/Context;

    iput-object p2, p0, Lce/l;->b:Lkotlinx/coroutines/CoroutineDispatcher;

    iput-object p3, p0, Lce/l;->c:Lg5/d;

    return-void
.end method

.method public static final a(Lce/l;)Ljava/util/List;
    .locals 4

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/UserHandle;->semGetIdentifier()I

    move-result v0

    const/4 v1, 0x2

    iget-object v2, p0, Lce/l;->c:Lg5/d;

    const v3, 0x7fffffff

    invoke-interface {v2, v3, v1, v0}, Lg5/d;->J(III)[Lcom/android/wm/shell/util/GroupedRecentTaskInfo;

    move-result-object v0

    const-string v1, "recentTasks.getRecentTas\u2026GetIdentifier()\n        )"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0}, Lnm/j;->m1([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/ui/common/util/GroupTask;->Companion:Lcom/honeyspace/ui/common/util/GroupTask$Companion;

    iget-object p0, p0, Lce/l;->a:Landroid/content/Context;

    invoke-virtual {v1, v0, p0}, Lcom/honeyspace/ui/common/util/GroupTask$Companion;->convertTaskList(Ljava/util/List;Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method
