.class public final Lcom/honeyspace/ui/common/quickoption/NotificationView$onSwipeEnd$lambda$9$lambda$8$$inlined$doOnEnd$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/quickoption/NotificationView;->onSwipeEnd()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic $cancel$inlined:Z

.field final synthetic this$0:Lcom/honeyspace/ui/common/quickoption/NotificationView;


# direct methods
.method public constructor <init>(ZLcom/honeyspace/ui/common/quickoption/NotificationView;)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/ui/common/quickoption/NotificationView$onSwipeEnd$lambda$9$lambda$8$$inlined$doOnEnd$1;->$cancel$inlined:Z

    iput-object p2, p0, Lcom/honeyspace/ui/common/quickoption/NotificationView$onSwipeEnd$lambda$9$lambda$8$$inlined$doOnEnd$1;->this$0:Lcom/honeyspace/ui/common/quickoption/NotificationView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .locals 0

    const-string p0, "animator"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    const-string v0, "animator"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-boolean p1, p0, Lcom/honeyspace/ui/common/quickoption/NotificationView$onSwipeEnd$lambda$9$lambda$8$$inlined$doOnEnd$1;->$cancel$inlined:Z

    if-eqz p1, :cond_0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/NotificationView$onSwipeEnd$lambda$9$lambda$8$$inlined$doOnEnd$1;->this$0:Lcom/honeyspace/ui/common/quickoption/NotificationView;

    invoke-static {p0}, Lcom/honeyspace/ui/common/quickoption/NotificationView;->access$cancelNotification(Lcom/honeyspace/ui/common/quickoption/NotificationView;)V

    :cond_0
    return-void
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .locals 0

    const-string p0, "animator"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 0

    const-string p0, "animator"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method
