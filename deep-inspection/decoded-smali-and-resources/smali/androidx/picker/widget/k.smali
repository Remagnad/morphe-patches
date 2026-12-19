.class public final Landroidx/picker/widget/k;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/transition/Transition$TransitionListener;


# instance fields
.field public a:Lf/e;

.field public final synthetic b:Landroidx/picker/widget/SeslAppPickerSelectLayout;


# direct methods
.method public constructor <init>(Landroidx/picker/widget/SeslAppPickerSelectLayout;)V
    .locals 0

    iput-object p1, p0, Landroidx/picker/widget/k;->b:Landroidx/picker/widget/SeslAppPickerSelectLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    iput-object p1, p0, Landroidx/picker/widget/k;->a:Lf/e;

    return-void
.end method


# virtual methods
.method public final onTransitionCancel(Landroid/transition/Transition;)V
    .locals 0

    return-void
.end method

.method public final onTransitionEnd(Landroid/transition/Transition;)V
    .locals 0

    iget-object p0, p0, Landroidx/picker/widget/k;->a:Lf/e;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lf/e;->run()V

    :cond_0
    return-void
.end method

.method public final onTransitionPause(Landroid/transition/Transition;)V
    .locals 0

    return-void
.end method

.method public final onTransitionResume(Landroid/transition/Transition;)V
    .locals 0

    return-void
.end method

.method public final onTransitionStart(Landroid/transition/Transition;)V
    .locals 2

    iget-object p1, p0, Landroidx/picker/widget/k;->b:Landroidx/picker/widget/SeslAppPickerSelectLayout;

    iget-object v0, p1, Landroidx/picker/widget/SeslAppPickerSelectLayout;->i:Landroidx/picker/widget/SeslAppPickerGridView;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getItemAnimator()Landroidx/recyclerview/widget/t1;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v1, "setItemAnimator = null"

    invoke-static {p1, v1}, Lx1/b;->a(Lx1/a;Ljava/lang/String;)V

    iget-object p1, p1, Landroidx/picker/widget/SeslAppPickerSelectLayout;->i:Landroidx/picker/widget/SeslAppPickerGridView;

    invoke-virtual {p1}, Landroid/view/View;->clearAnimation()V

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroidx/recyclerview/widget/RecyclerView;->setItemAnimator(Landroidx/recyclerview/widget/t1;)V

    new-instance p1, Lf/e;

    const/16 v1, 0x8

    invoke-direct {p1, v1, p0, v0}, Lf/e;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    iput-object p1, p0, Landroidx/picker/widget/k;->a:Lf/e;

    :cond_0
    return-void
.end method
