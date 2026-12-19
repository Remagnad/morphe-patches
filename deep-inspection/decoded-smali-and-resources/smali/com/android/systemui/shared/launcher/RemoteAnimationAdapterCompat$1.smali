.class Lcom/android/systemui/shared/launcher/RemoteAnimationAdapterCompat$1;
.super Lcom/samsung/android/view/IRemoteAnimationMergeCallback$Stub;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/shared/launcher/RemoteAnimationAdapterCompat;->wrapAnimationMergeCallback(Ljava/lang/Runnable;)Lcom/samsung/android/view/IRemoteAnimationMergeCallback$Stub;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic val$onMerged:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>(Ljava/lang/Runnable;)V
    .locals 0

    iput-object p1, p0, Lcom/android/systemui/shared/launcher/RemoteAnimationAdapterCompat$1;->val$onMerged:Ljava/lang/Runnable;

    invoke-direct {p0}, Lcom/samsung/android/view/IRemoteAnimationMergeCallback$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationMerged()V
    .locals 0

    iget-object p0, p0, Lcom/android/systemui/shared/launcher/RemoteAnimationAdapterCompat$1;->val$onMerged:Ljava/lang/Runnable;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method
