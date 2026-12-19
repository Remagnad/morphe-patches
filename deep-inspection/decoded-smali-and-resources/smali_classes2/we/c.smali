.class public final Lwe/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lze/a;
.implements Lcom/honeyspace/common/log/LogTag;


# static fields
.field public static final j:Ljava/util/Set;


# instance fields
.field public final e:Landroid/content/Context;

.field public final h:Ljava/lang/String;

.field public final i:Lkotlinx/coroutines/flow/Flow;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    const-string v0, "android"

    const-string v1, "system"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ltm/a;->s0([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lwe/c;->j:Ljava/util/Set;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lwe/c;->e:Landroid/content/Context;

    const-string p1, "TaskSwitcherRepositoryImpl"

    iput-object p1, p0, Lwe/c;->h:Ljava/lang/String;

    new-instance p1, Lwe/b;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, Lwe/b;-><init>(Lwe/c;Lkotlin/coroutines/Continuation;)V

    invoke-static {p1}, Lkotlinx/coroutines/flow/FlowKt;->callbackFlow(Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    iput-object p1, p0, Lwe/c;->i:Lkotlinx/coroutines/flow/Flow;

    return-void
.end method

.method public static final a(Lwe/c;I)Lye/a;
    .locals 7

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lcom/android/systemui/shared/system/ActivityManagerWrapper;->getInstance()Lcom/android/systemui/shared/system/ActivityManagerWrapper;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/systemui/shared/system/ActivityManagerWrapper;->getRunningTasks(Z)[Landroid/app/ActivityManager$RunningTaskInfo;

    move-result-object v0

    const-string v2, "tasks"

    invoke-static {v0, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    array-length v2, v0

    move v3, v1

    :goto_0
    const/4 v4, 0x0

    if-ge v3, v2, :cond_2

    aget-object v5, v0, v3

    iget v6, v5, Landroid/app/ActivityManager$RunningTaskInfo;->taskId:I

    if-ne v6, p1, :cond_0

    const/4 v6, 0x1

    goto :goto_1

    :cond_0
    move v6, v1

    :goto_1
    if-eqz v6, :cond_1

    goto :goto_2

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    move-object v5, v4

    :goto_2
    if-eqz v5, :cond_3

    invoke-virtual {p0, v5}, Lwe/c;->b(Landroid/app/ActivityManager$RunningTaskInfo;)Lye/a;

    move-result-object v4

    :cond_3
    return-object v4
.end method


# virtual methods
.method public final b(Landroid/app/ActivityManager$RunningTaskInfo;)Lye/a;
    .locals 12

    new-instance v11, Lye/a;

    iget v1, p1, Landroid/app/ActivityManager$RunningTaskInfo;->taskId:I

    invoke-static {p1}, Lcom/honeyspace/common/reflection/RunningTaskInfoExtensionKt;->getUserId(Landroid/app/ActivityManager$RunningTaskInfo;)I

    move-result v2

    iget-object v0, p1, Landroid/app/ActivityManager$RunningTaskInfo;->baseIntent:Landroid/content/Intent;

    invoke-virtual {v0}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v3

    iget-object v4, p1, Landroid/app/ActivityManager$RunningTaskInfo;->taskDescription:Landroid/app/ActivityManager$TaskDescription;

    invoke-virtual {p1}, Landroid/app/ActivityManager$RunningTaskInfo;->semIsFreeform()Z

    move-result v5

    iget-object p0, p0, Lwe/c;->e:Landroid/content/Context;

    invoke-static {p1, p0}, Lcom/honeyspace/common/reflection/RunningTaskInfoExtensionKt;->getDrawable(Landroid/app/ActivityManager$RunningTaskInfo;Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    invoke-static {p1}, Lcom/honeyspace/common/reflection/RunningTaskInfoExtensionKt;->getDisplayId(Landroid/app/ActivityManager$RunningTaskInfo;)I

    move-result v7

    invoke-static {p1, p0}, Lcom/honeyspace/common/reflection/RunningTaskInfoExtensionKt;->getTitle(Landroid/app/ActivityManager$RunningTaskInfo;Landroid/content/Context;)Ljava/lang/String;

    move-result-object v8

    iget-object p0, p1, Landroid/app/ActivityManager$RunningTaskInfo;->baseIntent:Landroid/content/Intent;

    invoke-virtual {p0}, Landroid/content/Intent;->getFlags()I

    move-result p0

    const/high16 p1, 0x800000

    invoke-static {p0, p1}, Lcom/honeyspace/ui/common/dex/ExclusiveTasksKt;->checkFlags(II)Z

    move-result v9

    const/16 v10, 0x80

    move-object v0, v11

    invoke-direct/range {v0 .. v10}, Lye/a;-><init>(IILandroid/content/ComponentName;Landroid/app/ActivityManager$TaskDescription;ZLandroid/graphics/drawable/Drawable;ILjava/lang/String;ZI)V

    return-object v11
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lwe/c;->h:Ljava/lang/String;

    return-object p0
.end method
