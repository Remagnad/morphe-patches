.class public interface abstract Lcom/honeyspace/ui/common/taskScene/data/repository/AppLockRepositoryImpl$AppLockRepositoryModule;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation runtime Ldagger/Module;
.end annotation

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/ui/common/taskScene/data/repository/AppLockRepositoryImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "AppLockRepositoryModule"
.end annotation


# virtual methods
.method public abstract bindAppLockRepository(Lcom/honeyspace/ui/common/taskScene/data/repository/AppLockRepositoryImpl;)Lcom/honeyspace/ui/common/taskScene/domain/repository/AppLockRepository;
    .annotation runtime Ldagger/Binds;
    .end annotation

    .annotation runtime Ljavax/inject/Singleton;
    .end annotation
.end method
