.class public interface abstract Lcom/honeyspace/common/di/HoneyComponent$Builder;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/common/di/HoneyComponent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Builder"
.end annotation


# virtual methods
.method public abstract build()Lcom/honeyspace/common/di/HoneyComponent;
.end method

.method public abstract setContext(Landroid/content/Context;)Lcom/honeyspace/common/di/HoneyComponent$Builder;
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/BindsInstance;
        .end annotation
    .end param
.end method

.method public abstract setHoneyData(Lcom/honeyspace/sdk/HoneyData;)Lcom/honeyspace/common/di/HoneyComponent$Builder;
    .param p1    # Lcom/honeyspace/sdk/HoneyData;
        .annotation runtime Ldagger/BindsInstance;
        .end annotation
    .end param
.end method

.method public abstract setHoneyInfo(Lcom/honeyspace/sdk/HoneyInfo;)Lcom/honeyspace/common/di/HoneyComponent$Builder;
    .param p1    # Lcom/honeyspace/sdk/HoneyInfo;
        .annotation runtime Ldagger/BindsInstance;
        .end annotation
    .end param
.end method

.method public abstract setLifeCycle(Landroidx/lifecycle/Lifecycle;)Lcom/honeyspace/common/di/HoneyComponent$Builder;
    .param p1    # Landroidx/lifecycle/Lifecycle;
        .annotation runtime Lcom/honeyspace/common/di/qualifier/UiLifeCycle;
        .end annotation

        .annotation runtime Ldagger/BindsInstance;
        .end annotation
    .end param
.end method
