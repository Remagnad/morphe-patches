.class public interface abstract Lcom/android/systemui/unfold/UnfoldSharedComponent;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation runtime Ldagger/Component;
    modules = {
        Lcom/android/systemui/unfold/UnfoldSharedModule;
    }
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/unfold/UnfoldSharedComponent$Factory;
    }
.end annotation

.annotation runtime Ljavax/inject/Singleton;
.end annotation


# virtual methods
.method public abstract getHingeAngleProvider()Lcom/android/systemui/unfold/updates/hinge/HingeAngleProvider;
.end method

.method public abstract getRotationChangeProvider()Lcom/android/systemui/unfold/updates/RotationChangeProvider;
.end method

.method public abstract getUnfoldTransitionProvider()Ljava/util/Optional;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Optional<",
            "Lcom/android/systemui/unfold/UnfoldTransitionProgressProvider;",
            ">;"
        }
    .end annotation
.end method
