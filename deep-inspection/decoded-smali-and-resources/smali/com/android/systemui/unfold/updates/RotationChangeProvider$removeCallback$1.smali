.class final Lcom/android/systemui/unfold/updates/RotationChangeProvider$removeCallback$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/unfold/updates/RotationChangeProvider;->removeCallback(Lcom/android/systemui/unfold/updates/RotationChangeProvider$RotationListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic $listener:Lcom/android/systemui/unfold/updates/RotationChangeProvider$RotationListener;

.field final synthetic this$0:Lcom/android/systemui/unfold/updates/RotationChangeProvider;


# direct methods
.method public constructor <init>(Lcom/android/systemui/unfold/updates/RotationChangeProvider;Lcom/android/systemui/unfold/updates/RotationChangeProvider$RotationListener;)V
    .locals 0

    iput-object p1, p0, Lcom/android/systemui/unfold/updates/RotationChangeProvider$removeCallback$1;->this$0:Lcom/android/systemui/unfold/updates/RotationChangeProvider;

    iput-object p2, p0, Lcom/android/systemui/unfold/updates/RotationChangeProvider$removeCallback$1;->$listener:Lcom/android/systemui/unfold/updates/RotationChangeProvider$RotationListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Lcom/android/systemui/unfold/updates/RotationChangeProvider$removeCallback$1;->this$0:Lcom/android/systemui/unfold/updates/RotationChangeProvider;

    invoke-static {v0}, Lcom/android/systemui/unfold/updates/RotationChangeProvider;->access$getListeners$p(Lcom/android/systemui/unfold/updates/RotationChangeProvider;)Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lcom/android/systemui/unfold/updates/RotationChangeProvider$removeCallback$1;->$listener:Lcom/android/systemui/unfold/updates/RotationChangeProvider$RotationListener;

    invoke-interface {v0, v1}, Ljava/util/Collection;->remove(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/android/systemui/unfold/updates/RotationChangeProvider$removeCallback$1;->this$0:Lcom/android/systemui/unfold/updates/RotationChangeProvider;

    invoke-static {v0}, Lcom/android/systemui/unfold/updates/RotationChangeProvider;->access$getListeners$p(Lcom/android/systemui/unfold/updates/RotationChangeProvider;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/systemui/unfold/updates/RotationChangeProvider$removeCallback$1;->this$0:Lcom/android/systemui/unfold/updates/RotationChangeProvider;

    invoke-static {v0}, Lcom/android/systemui/unfold/updates/RotationChangeProvider;->access$unsubscribeToRotation(Lcom/android/systemui/unfold/updates/RotationChangeProvider;)V

    iget-object p0, p0, Lcom/android/systemui/unfold/updates/RotationChangeProvider$removeCallback$1;->this$0:Lcom/android/systemui/unfold/updates/RotationChangeProvider;

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/android/systemui/unfold/updates/RotationChangeProvider;->access$setLastRotation$p(Lcom/android/systemui/unfold/updates/RotationChangeProvider;Ljava/lang/Integer;)V

    :cond_0
    return-void
.end method
