.class public final Lt9/f;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnAttachStateChangeListener;


# instance fields
.field public final synthetic e:Landroid/view/View;

.field public final synthetic h:Ld9/m;

.field public final synthetic i:Lt9/g;

.field public final synthetic j:Lt9/a;

.field public final synthetic k:Lkotlinx/coroutines/CoroutineScope;


# direct methods
.method public constructor <init>(Landroid/view/View;Ld9/m;Lt9/g;Lt9/a;Lkotlinx/coroutines/CoroutineScope;)V
    .locals 0

    iput-object p1, p0, Lt9/f;->e:Landroid/view/View;

    iput-object p2, p0, Lt9/f;->h:Ld9/m;

    iput-object p3, p0, Lt9/f;->i:Lt9/g;

    iput-object p4, p0, Lt9/f;->j:Lt9/a;

    iput-object p5, p0, Lt9/f;->k:Lkotlinx/coroutines/CoroutineScope;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onViewAttachedToWindow(Landroid/view/View;)V
    .locals 7

    const-string v0, "view"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, Lt9/f;->e:Landroid/view/View;

    invoke-virtual {p1, p0}, Landroid/view/View;->removeOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    iget-object p1, p0, Lt9/f;->i:Lt9/g;

    iget-object p1, p1, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    const-string v0, "itemView"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1}, Landroidx/lifecycle/ViewKt;->findViewTreeLifecycleOwner(Landroid/view/View;)Landroidx/lifecycle/LifecycleOwner;

    move-result-object p1

    iget-object v0, p0, Lt9/f;->h:Ld9/m;

    invoke-virtual {v0, p1}, Landroidx/databinding/ViewDataBinding;->setLifecycleOwner(Landroidx/lifecycle/LifecycleOwner;)V

    iget-object v3, p0, Lt9/f;->i:Lt9/g;

    iget-object p1, v3, Lt9/g;->h:Ld9/m;

    iget-object p1, p1, Ld9/m;->i:Ld9/k;

    iget-object p1, p1, Ld9/k;->e:Landroid/widget/TextView;

    new-instance v0, Lf/o0;

    iget-object v2, p0, Lt9/f;->h:Ld9/m;

    iget-object v4, p0, Lt9/f;->j:Lt9/a;

    iget-object v5, p0, Lt9/f;->k:Lkotlinx/coroutines/CoroutineScope;

    const/4 v6, 0x1

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lf/o0;-><init>(Ljava/lang/Object;Lt9/d;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public final onViewDetachedFromWindow(Landroid/view/View;)V
    .locals 0

    const-string p0, "view"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method
