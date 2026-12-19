.class public interface abstract Lcom/honeyspace/common/di/HoneySpaceComponent$Builder;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/common/di/HoneySpaceComponent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Builder"
.end annotation


# virtual methods
.method public abstract build()Lcom/honeyspace/common/di/HoneySpaceComponent;
.end method

.method public abstract setSpaceInfo(Lcom/honeyspace/common/di/HoneySpaceInfo;)Lcom/honeyspace/common/di/HoneySpaceComponent$Builder;
    .param p1    # Lcom/honeyspace/common/di/HoneySpaceInfo;
        .annotation runtime Ldagger/BindsInstance;
        .end annotation
    .end param
.end method

.method public abstract setSpacePreferences(Lcom/honeyspace/sdk/source/PreferenceDataSource;)Lcom/honeyspace/common/di/HoneySpaceComponent$Builder;
    .param p1    # Lcom/honeyspace/sdk/source/PreferenceDataSource;
        .annotation runtime Ldagger/BindsInstance;
        .end annotation
    .end param
.end method
