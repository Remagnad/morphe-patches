.class public final Lcom/honeyspace/ui/common/QuickOptionUtilImpl$animateClose$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->animateClose(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic $view:Landroid/view/View;

.field final synthetic this$0:Lcom/honeyspace/ui/common/QuickOptionUtilImpl;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/QuickOptionUtilImpl;Landroid/view/View;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl$animateClose$1;->this$0:Lcom/honeyspace/ui/common/QuickOptionUtilImpl;

    iput-object p2, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl$animateClose$1;->$view:Landroid/view/View;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    const-string v0, "animation"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl$animateClose$1;->this$0:Lcom/honeyspace/ui/common/QuickOptionUtilImpl;

    invoke-static {p1}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->access$getScreen$p(Lcom/honeyspace/ui/common/QuickOptionUtilImpl;)Landroid/view/ViewGroup;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p0, p0, Lcom/honeyspace/ui/common/QuickOptionUtilImpl$animateClose$1;->$view:Landroid/view/View;

    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    return-void

    :cond_0
    const-string p0, "screen"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method
