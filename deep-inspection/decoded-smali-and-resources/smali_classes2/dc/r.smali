.class public final Ldc/r;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lgc/b;
.implements Lcom/honeyspace/common/log/LogTag;


# static fields
.field public static final m:Ljava/util/Set;


# instance fields
.field public displayHelper:Lcom/honeyspace/common/utils/DisplayHelper;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public final e:Landroid/content/Context;

.field public final h:Lcom/honeyspace/ui/common/model/IconItemDataCreator;

.field public final i:Lcom/honeyspace/sdk/database/HoneyDataSource;

.field public final j:Lcom/honeyspace/common/reflection/UserManagerReflection;

.field public final k:Ljava/lang/String;

.field public final l:Lkotlinx/coroutines/flow/Flow;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    const-string v0, "android"

    const-string v1, "system"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ltm/a;->s0([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Ldc/r;->m:Ljava/util/Set;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/ui/common/model/IconItemDataCreator;Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/common/reflection/UserManagerReflection;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "iconItemCreator"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeyDataSource"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "userManagerReflection"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldc/r;->e:Landroid/content/Context;

    iput-object p2, p0, Ldc/r;->h:Lcom/honeyspace/ui/common/model/IconItemDataCreator;

    iput-object p3, p0, Ldc/r;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    iput-object p4, p0, Ldc/r;->j:Lcom/honeyspace/common/reflection/UserManagerReflection;

    const-string p1, "RunningTaskRepositoryImpl"

    iput-object p1, p0, Ldc/r;->k:Ljava/lang/String;

    new-instance p1, Ldc/q;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Ldc/q;-><init>(Ldc/r;Lkotlin/coroutines/Continuation;)V

    invoke-static {p1}, Lkotlinx/coroutines/flow/FlowKt;->callbackFlow(Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    iput-object p1, p0, Ldc/r;->l:Lkotlinx/coroutines/flow/Flow;

    return-void
.end method


# virtual methods
.method public final a(Landroid/content/ComponentName;ILkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 8

    iget-object v0, p0, Ldc/r;->h:Lcom/honeyspace/ui/common/model/IconItemDataCreator;

    iget-object p0, p0, Ldc/r;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {p0}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getNewHoneyId()I

    move-result v1

    new-instance v2, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-static {p2}, Landroid/os/UserHandle;->semOf(I)Landroid/os/UserHandle;

    move-result-object p0

    const-string p2, "semOf(userId)"

    invoke-static {p0, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v2, p1, p0}, Lcom/honeyspace/sdk/source/entity/ComponentKey;-><init>(Landroid/content/ComponentName;Landroid/os/UserHandle;)V

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/16 v6, 0xc

    const/4 v7, 0x0

    move-object v5, p3

    invoke-static/range {v0 .. v7}, Lcom/honeyspace/ui/common/model/IconItemDataCreator;->createAppItem$default(Lcom/honeyspace/ui/common/model/IconItemDataCreator;ILcom/honeyspace/sdk/source/entity/ComponentKey;Lcom/honeyspace/sdk/source/entity/IconStyle;ZLkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final b(I)Lyc/g;
    .locals 7

    invoke-static {}, Lcom/android/systemui/shared/system/ActivityManagerWrapper;->getInstance()Lcom/android/systemui/shared/system/ActivityManagerWrapper;

    move-result-object v0

    const/4 v1, -0x1

    const v2, 0x7fffffff

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3, v1}, Lcom/android/systemui/shared/system/ActivityManagerWrapper;->getRunningTasks(IZI)[Landroid/app/ActivityManager$RunningTaskInfo;

    move-result-object v0

    const-string v1, "getInstance().getRunning\u2026INVALID_DISPLAY\n        )"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    array-length v1, v0

    move v2, v3

    :goto_0
    const/4 v4, 0x0

    if-ge v2, v1, :cond_2

    aget-object v5, v0, v2

    iget v6, v5, Landroid/app/ActivityManager$RunningTaskInfo;->taskId:I

    if-ne v6, p1, :cond_0

    const/4 v6, 0x1

    goto :goto_1

    :cond_0
    move v6, v3

    :goto_1
    if-eqz v6, :cond_1

    goto :goto_2

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    move-object v5, v4

    :goto_2
    if-eqz v5, :cond_3

    invoke-virtual {p0, v5}, Ldc/r;->c(Landroid/app/ActivityManager$RunningTaskInfo;)Lyc/g;

    move-result-object v4

    :cond_3
    return-object v4
.end method

.method public final c(Landroid/app/ActivityManager$RunningTaskInfo;)Lyc/g;
    .locals 11

    new-instance v10, Lyc/g;

    iget v1, p1, Landroid/app/ActivityManager$RunningTaskInfo;->taskId:I

    invoke-static {p1}, Lcom/honeyspace/common/reflection/RunningTaskInfoExtensionKt;->getUserId(Landroid/app/ActivityManager$RunningTaskInfo;)I

    move-result v2

    iget-object v0, p1, Landroid/app/ActivityManager$RunningTaskInfo;->baseIntent:Landroid/content/Intent;

    invoke-virtual {v0}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v3

    iget-object v4, p1, Landroid/app/ActivityManager$RunningTaskInfo;->taskDescription:Landroid/app/ActivityManager$TaskDescription;

    invoke-virtual {p1}, Landroid/app/ActivityManager$RunningTaskInfo;->semIsFreeform()Z

    move-result v5

    iget-object p0, p0, Ldc/r;->e:Landroid/content/Context;

    invoke-static {p1, p0}, Lcom/honeyspace/common/reflection/RunningTaskInfoExtensionKt;->getDrawable(Landroid/app/ActivityManager$RunningTaskInfo;Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    invoke-static {p1}, Lcom/honeyspace/common/reflection/RunningTaskInfoExtensionKt;->getDisplayId(Landroid/app/ActivityManager$RunningTaskInfo;)I

    move-result v7

    iget-object p0, p1, Landroid/app/ActivityManager$RunningTaskInfo;->baseIntent:Landroid/content/Intent;

    invoke-virtual {p0}, Landroid/content/Intent;->getFlags()I

    move-result p0

    const/high16 p1, 0x800000

    invoke-static {p0, p1}, Lcom/honeyspace/ui/common/dex/ExclusiveTasksKt;->checkFlags(II)Z

    move-result v8

    const/16 v9, 0x180

    move-object v0, v10

    invoke-direct/range {v0 .. v9}, Lyc/g;-><init>(IILandroid/content/ComponentName;Landroid/app/ActivityManager$TaskDescription;ZLandroid/graphics/drawable/Drawable;IZI)V

    return-object v10
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Ldc/r;->k:Ljava/lang/String;

    return-object p0
.end method
