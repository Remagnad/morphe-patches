.class public interface abstract Lcom/android/systemui/unfold/updates/FoldStateProvider;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/android/systemui/unfold/util/CallbackController;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/unfold/updates/FoldStateProvider$FoldUpdate;,
        Lcom/android/systemui/unfold/updates/FoldStateProvider$FoldUpdatesListener;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/android/systemui/unfold/util/CallbackController<",
        "Lcom/android/systemui/unfold/updates/FoldStateProvider$FoldUpdatesListener;",
        ">;"
    }
.end annotation


# virtual methods
.method public abstract isFinishedOpening()Z
.end method

.method public abstract start()V
.end method

.method public abstract stop()V
.end method
