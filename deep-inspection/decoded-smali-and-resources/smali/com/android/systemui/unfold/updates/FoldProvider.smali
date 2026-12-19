.class public interface abstract Lcom/android/systemui/unfold/updates/FoldProvider;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/unfold/updates/FoldProvider$FoldCallback;
    }
.end annotation


# virtual methods
.method public abstract registerCallback(Lcom/android/systemui/unfold/updates/FoldProvider$FoldCallback;Ljava/util/concurrent/Executor;)V
.end method

.method public abstract unregisterCallback(Lcom/android/systemui/unfold/updates/FoldProvider$FoldCallback;)V
.end method
