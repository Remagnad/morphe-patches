.class public interface abstract Lcom/android/systemui/unfold/RemoteUnfoldSharedComponent;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation runtime Ldagger/Component;
    modules = {
        Lcom/android/systemui/unfold/UnfoldRemoteModule;
    }
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/unfold/RemoteUnfoldSharedComponent$Factory;
    }
.end annotation

.annotation runtime Ljavax/inject/Singleton;
.end annotation


# virtual methods
.method public abstract getRemoteTransitionProgress()Ljava/util/Optional;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Optional<",
            "Lcom/android/systemui/unfold/progress/RemoteUnfoldTransitionReceiver;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getRotationChangeProvider()Lcom/android/systemui/unfold/updates/RotationChangeProvider;
.end method
