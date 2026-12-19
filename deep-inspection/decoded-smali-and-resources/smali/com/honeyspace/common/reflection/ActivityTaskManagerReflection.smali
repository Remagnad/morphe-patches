.class public final Lcom/honeyspace/common/reflection/ActivityTaskManagerReflection;
.super Lcom/honeyspace/common/reflection/AbstractBaseReflection;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation runtime Ljavax/inject/Singleton;
.end annotation


# instance fields
.field private final context:Landroid/content/Context;

.field public instance:Ljava/lang/Object;

.field private final tag:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/honeyspace/common/reflection/AbstractBaseReflection;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/common/reflection/ActivityTaskManagerReflection;->context:Landroid/content/Context;

    const-string v0, "ActivityTaskManagerReflection"

    iput-object v0, p0, Lcom/honeyspace/common/reflection/ActivityTaskManagerReflection;->tag:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/honeyspace/common/reflection/ActivityTaskManagerReflection;->getBaseClassName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/honeyspace/common/reflection/AbstractBaseReflection;->getClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/honeyspace/common/reflection/AbstractBaseReflection;->loadReflection(Ljava/lang/Class;)V

    :try_start_0
    invoke-virtual {p0}, Lcom/honeyspace/common/reflection/ActivityTaskManagerReflection;->getBaseClassName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    const-string v0, "context.getSystemService(c)"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/honeyspace/common/reflection/ActivityTaskManagerReflection;->setInstance(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "fail get ActivityTaskManager "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private final getMultiTaskingBinder()Ljava/lang/Object;
    .locals 2

    invoke-direct {p0}, Lcom/honeyspace/common/reflection/ActivityTaskManagerReflection;->getService()Ljava/lang/Object;

    move-result-object v0

    const-string v1, "getMultiTaskingBinder"

    invoke-virtual {p0, v0, v1}, Lcom/honeyspace/common/reflection/AbstractBaseReflection;->invokeNormalMethod(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    const-string v0, "invokeNormalMethod(getSe\u2026 \"getMultiTaskingBinder\")"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method private final getMultiWindowManager()Ljava/lang/Object;
    .locals 2

    invoke-direct {p0}, Lcom/honeyspace/common/reflection/ActivityTaskManagerReflection;->getMultiTaskingBinder()Ljava/lang/Object;

    move-result-object v0

    const-string v1, "get"

    invoke-virtual {p0, v0, v1}, Lcom/honeyspace/common/reflection/AbstractBaseReflection;->invokeNormalMethod(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    const-string v0, "invokeNormalMethod(getMultiTaskingBinder(), \"get\")"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method private final getService()Ljava/lang/Object;
    .locals 1

    const-string v0, "getService"

    invoke-virtual {p0, v0}, Lcom/honeyspace/common/reflection/AbstractBaseReflection;->invokeStaticMethod(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    const-string v0, "invokeStaticMethod(\"getService\")"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method


# virtual methods
.method public final getAllRunningTasks(IZ)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IZ)",
            "Ljava/util/List<",
            "Landroid/app/ActivityManager$RunningTaskInfo;",
            ">;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/honeyspace/common/reflection/ActivityTaskManagerReflection;->getInstance()Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lzn/b;->d(Ljava/lang/Object;)Lzn/b;

    move-result-object p0

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v0, v1

    const/4 p1, 0x1

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    aput-object p2, v0, p1

    const-string p1, "getTasks"

    invoke-virtual {p0, p1, v0}, Lzn/b;->b(Ljava/lang/String;[Ljava/lang/Object;)Lzn/b;

    move-result-object p0

    const-string p1, "on(instance)\n           \u2026cents)\n            .get()"

    iget-object p0, p0, Lzn/b;->b:Ljava/lang/Object;

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Ljava/util/List;

    invoke-static {p0}, Lnm/m;->W0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getBaseClassName()Ljava/lang/String;
    .locals 0

    const-string p0, "android.app.ActivityTaskManager"

    return-object p0
.end method

.method public final getInstance()Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/reflection/ActivityTaskManagerReflection;->instance:Ljava/lang/Object;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "instance"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getRunningTasks(IZI)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IZI)",
            "Ljava/util/List<",
            "Landroid/app/ActivityManager$RunningTaskInfo;",
            ">;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/honeyspace/common/reflection/ActivityTaskManagerReflection;->getInstance()Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lzn/b;->d(Ljava/lang/Object;)Lzn/b;

    move-result-object p0

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v0, v1

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v0, p2

    const-string p1, "getTasks"

    invoke-virtual {p0, p1, v0}, Lzn/b;->b(Ljava/lang/String;[Ljava/lang/Object;)Lzn/b;

    move-result-object p0

    const-string p1, "on(instance)\n           \u2026cents)\n            .get()"

    iget-object p0, p0, Lzn/b;->b:Ljava/lang/Object;

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Ljava/util/List;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager$RunningTaskInfo;

    invoke-static {v0}, Lcom/honeyspace/common/reflection/RunningTaskInfoExtensionKt;->getActivityType(Landroid/app/ActivityManager$RunningTaskInfo;)I

    move-result v1

    if-ne v1, p2, :cond_1

    invoke-static {v0}, Lcom/honeyspace/common/reflection/RunningTaskInfoExtensionKt;->getDisplayId(Landroid/app/ActivityManager$RunningTaskInfo;)I

    move-result v1

    if-eq v1, p3, :cond_2

    :cond_1
    iget v1, v0, Landroid/app/ActivityManager$RunningTaskInfo;->numActivities:I

    if-lez v1, :cond_0

    :cond_2
    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_3
    return-object p1
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/reflection/ActivityTaskManagerReflection;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final minimizeTaskById(I)V
    .locals 2

    invoke-direct {p0}, Lcom/honeyspace/common/reflection/ActivityTaskManagerReflection;->getMultiWindowManager()Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lzn/b;->d(Ljava/lang/Object;)Lzn/b;

    move-result-object p0

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v0, v1

    const-string p1, "minimizeTaskById"

    invoke-virtual {p0, p1, v0}, Lzn/b;->b(Ljava/lang/String;[Ljava/lang/Object;)Lzn/b;

    return-void
.end method

.method public final setInstance(Ljava/lang/Object;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/common/reflection/ActivityTaskManagerReflection;->instance:Ljava/lang/Object;

    return-void
.end method
