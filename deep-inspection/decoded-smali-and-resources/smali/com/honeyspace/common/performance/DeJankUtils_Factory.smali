.class public final Lcom/honeyspace/common/performance/DeJankUtils_Factory;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ldagger/internal/Factory;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/common/performance/DeJankUtils_Factory$InstanceHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldagger/internal/Factory<",
        "Lcom/honeyspace/common/performance/DeJankUtils;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static create()Lcom/honeyspace/common/performance/DeJankUtils_Factory;
    .locals 1

    invoke-static {}, Lcom/honeyspace/common/performance/DeJankUtils_Factory$InstanceHolder;->a()Lcom/honeyspace/common/performance/DeJankUtils_Factory;

    move-result-object v0

    return-object v0
.end method

.method public static newInstance()Lcom/honeyspace/common/performance/DeJankUtils;
    .locals 1

    new-instance v0, Lcom/honeyspace/common/performance/DeJankUtils;

    invoke-direct {v0}, Lcom/honeyspace/common/performance/DeJankUtils;-><init>()V

    return-object v0
.end method


# virtual methods
.method public get()Lcom/honeyspace/common/performance/DeJankUtils;
    .locals 0

    .line 2
    invoke-static {}, Lcom/honeyspace/common/performance/DeJankUtils_Factory;->newInstance()Lcom/honeyspace/common/performance/DeJankUtils;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic get()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/common/performance/DeJankUtils_Factory;->get()Lcom/honeyspace/common/performance/DeJankUtils;

    move-result-object p0

    return-object p0
.end method
