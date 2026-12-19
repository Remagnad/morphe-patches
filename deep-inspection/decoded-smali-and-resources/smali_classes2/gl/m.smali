.class public final Lgl/m;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/di/HoneyComponent$Builder;


# instance fields
.field public final a:Lgl/t;

.field public final b:Lgl/q;

.field public c:Landroid/content/Context;

.field public d:Landroidx/lifecycle/Lifecycle;

.field public e:Lcom/honeyspace/sdk/HoneyInfo;

.field public f:Lcom/honeyspace/sdk/HoneyData;


# direct methods
.method public constructor <init>(Lgl/t;Lgl/q;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lgl/m;->a:Lgl/t;

    iput-object p2, p0, Lgl/m;->b:Lgl/q;

    return-void
.end method


# virtual methods
.method public final build()Lcom/honeyspace/common/di/HoneyComponent;
    .locals 10

    iget-object v0, p0, Lgl/m;->c:Landroid/content/Context;

    const-class v1, Landroid/content/Context;

    invoke-static {v0, v1}, Ldagger/internal/Preconditions;->checkBuilderRequirement(Ljava/lang/Object;Ljava/lang/Class;)V

    iget-object v0, p0, Lgl/m;->e:Lcom/honeyspace/sdk/HoneyInfo;

    const-class v1, Lcom/honeyspace/sdk/HoneyInfo;

    invoke-static {v0, v1}, Ldagger/internal/Preconditions;->checkBuilderRequirement(Ljava/lang/Object;Ljava/lang/Class;)V

    iget-object v0, p0, Lgl/m;->f:Lcom/honeyspace/sdk/HoneyData;

    const-class v1, Lcom/honeyspace/sdk/HoneyData;

    invoke-static {v0, v1}, Ldagger/internal/Preconditions;->checkBuilderRequirement(Ljava/lang/Object;Ljava/lang/Class;)V

    new-instance v0, Lgl/o;

    iget-object v3, p0, Lgl/m;->a:Lgl/t;

    iget-object v4, p0, Lgl/m;->b:Lgl/q;

    new-instance v5, Lcom/honeyspace/common/di/HoneyCoroutineModule;

    invoke-direct {v5}, Lcom/honeyspace/common/di/HoneyCoroutineModule;-><init>()V

    iget-object v6, p0, Lgl/m;->c:Landroid/content/Context;

    iget-object v7, p0, Lgl/m;->d:Landroidx/lifecycle/Lifecycle;

    iget-object v8, p0, Lgl/m;->e:Lcom/honeyspace/sdk/HoneyInfo;

    iget-object v9, p0, Lgl/m;->f:Lcom/honeyspace/sdk/HoneyData;

    move-object v2, v0

    invoke-direct/range {v2 .. v9}, Lgl/o;-><init>(Lgl/t;Lgl/q;Lcom/honeyspace/common/di/HoneyCoroutineModule;Landroid/content/Context;Landroidx/lifecycle/Lifecycle;Lcom/honeyspace/sdk/HoneyInfo;Lcom/honeyspace/sdk/HoneyData;)V

    return-object v0
.end method

.method public final setContext(Landroid/content/Context;)Lcom/honeyspace/common/di/HoneyComponent$Builder;
    .locals 0

    invoke-static {p1}, Ldagger/internal/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/Context;

    iput-object p1, p0, Lgl/m;->c:Landroid/content/Context;

    return-object p0
.end method

.method public final setHoneyData(Lcom/honeyspace/sdk/HoneyData;)Lcom/honeyspace/common/di/HoneyComponent$Builder;
    .locals 0

    invoke-static {p1}, Ldagger/internal/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/sdk/HoneyData;

    iput-object p1, p0, Lgl/m;->f:Lcom/honeyspace/sdk/HoneyData;

    return-object p0
.end method

.method public final setHoneyInfo(Lcom/honeyspace/sdk/HoneyInfo;)Lcom/honeyspace/common/di/HoneyComponent$Builder;
    .locals 0

    invoke-static {p1}, Ldagger/internal/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/sdk/HoneyInfo;

    iput-object p1, p0, Lgl/m;->e:Lcom/honeyspace/sdk/HoneyInfo;

    return-object p0
.end method

.method public final setLifeCycle(Landroidx/lifecycle/Lifecycle;)Lcom/honeyspace/common/di/HoneyComponent$Builder;
    .locals 0

    iput-object p1, p0, Lgl/m;->d:Landroidx/lifecycle/Lifecycle;

    return-object p0
.end method
