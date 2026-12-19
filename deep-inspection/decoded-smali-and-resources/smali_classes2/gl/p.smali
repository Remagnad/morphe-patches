.class public final Lgl/p;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/di/HoneySpaceComponent$Builder;


# instance fields
.field public final a:Lgl/t;

.field public b:Lcom/honeyspace/common/di/HoneySpaceInfo;

.field public c:Lcom/honeyspace/sdk/source/PreferenceDataSource;


# direct methods
.method public constructor <init>(Lgl/t;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lgl/p;->a:Lgl/t;

    return-void
.end method


# virtual methods
.method public final build()Lcom/honeyspace/common/di/HoneySpaceComponent;
    .locals 9

    iget-object v0, p0, Lgl/p;->b:Lcom/honeyspace/common/di/HoneySpaceInfo;

    const-class v1, Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-static {v0, v1}, Ldagger/internal/Preconditions;->checkBuilderRequirement(Ljava/lang/Object;Ljava/lang/Class;)V

    iget-object v0, p0, Lgl/p;->c:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    const-class v1, Lcom/honeyspace/sdk/source/PreferenceDataSource;

    invoke-static {v0, v1}, Ldagger/internal/Preconditions;->checkBuilderRequirement(Ljava/lang/Object;Ljava/lang/Class;)V

    new-instance v0, Lgl/q;

    iget-object v3, p0, Lgl/p;->a:Lgl/t;

    new-instance v4, Lcom/honeyspace/common/di/HoneySpaceCoroutineModule;

    invoke-direct {v4}, Lcom/honeyspace/common/di/HoneySpaceCoroutineModule;-><init>()V

    new-instance v5, Lqh/a;

    invoke-direct {v5}, Lqh/a;-><init>()V

    new-instance v6, Loc/a;

    invoke-direct {v6}, Loc/a;-><init>()V

    iget-object v7, p0, Lgl/p;->b:Lcom/honeyspace/common/di/HoneySpaceInfo;

    iget-object v8, p0, Lgl/p;->c:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    move-object v2, v0

    invoke-direct/range {v2 .. v8}, Lgl/q;-><init>(Lgl/t;Lcom/honeyspace/common/di/HoneySpaceCoroutineModule;Lqh/a;Loc/a;Lcom/honeyspace/common/di/HoneySpaceInfo;Lcom/honeyspace/sdk/source/PreferenceDataSource;)V

    return-object v0
.end method

.method public final setSpaceInfo(Lcom/honeyspace/common/di/HoneySpaceInfo;)Lcom/honeyspace/common/di/HoneySpaceComponent$Builder;
    .locals 0

    invoke-static {p1}, Ldagger/internal/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/common/di/HoneySpaceInfo;

    iput-object p1, p0, Lgl/p;->b:Lcom/honeyspace/common/di/HoneySpaceInfo;

    return-object p0
.end method

.method public final setSpacePreferences(Lcom/honeyspace/sdk/source/PreferenceDataSource;)Lcom/honeyspace/common/di/HoneySpaceComponent$Builder;
    .locals 0

    invoke-static {p1}, Ldagger/internal/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/sdk/source/PreferenceDataSource;

    iput-object p1, p0, Lgl/p;->c:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    return-object p0
.end method
