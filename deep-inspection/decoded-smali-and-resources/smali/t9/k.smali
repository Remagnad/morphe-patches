.class public final Lt9/k;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnAttachStateChangeListener;


# instance fields
.field public final synthetic e:Landroid/view/View;

.field public final synthetic h:Ld9/m;

.field public final synthetic i:Lt9/l;

.field public final synthetic j:Lt9/a;

.field public final synthetic k:Lkotlinx/coroutines/CoroutineScope;

.field public final synthetic l:Ls9/b;


# direct methods
.method public constructor <init>(Landroid/view/View;Ld9/m;Lt9/l;Lt9/a;Lkotlinx/coroutines/CoroutineScope;Ls9/b;)V
    .locals 0

    iput-object p1, p0, Lt9/k;->e:Landroid/view/View;

    iput-object p2, p0, Lt9/k;->h:Ld9/m;

    iput-object p3, p0, Lt9/k;->i:Lt9/l;

    iput-object p4, p0, Lt9/k;->j:Lt9/a;

    iput-object p5, p0, Lt9/k;->k:Lkotlinx/coroutines/CoroutineScope;

    iput-object p6, p0, Lt9/k;->l:Ls9/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onViewAttachedToWindow(Landroid/view/View;)V
    .locals 7

    const-string v0, "view"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, Lt9/k;->e:Landroid/view/View;

    invoke-virtual {p1, p0}, Landroid/view/View;->removeOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    iget-object p1, p0, Lt9/k;->i:Lt9/l;

    iget-object p1, p1, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    const-string v0, "itemView"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1}, Landroidx/lifecycle/ViewKt;->findViewTreeLifecycleOwner(Landroid/view/View;)Landroidx/lifecycle/LifecycleOwner;

    move-result-object p1

    iget-object v0, p0, Lt9/k;->h:Ld9/m;

    invoke-virtual {v0, p1}, Landroidx/databinding/ViewDataBinding;->setLifecycleOwner(Landroidx/lifecycle/LifecycleOwner;)V

    iget-object v3, p0, Lt9/k;->i:Lt9/l;

    iget-object p1, v3, Lt9/l;->h:Ld9/m;

    iget-object p1, p1, Ld9/m;->h:Ld9/i;

    iget-object p1, p1, Ld9/i;->e:Landroid/widget/RelativeLayout;

    new-instance v0, Lf/o0;

    iget-object v2, p0, Lt9/k;->j:Lt9/a;

    iget-object v4, p0, Lt9/k;->k:Lkotlinx/coroutines/CoroutineScope;

    iget-object v5, p0, Lt9/k;->l:Ls9/b;

    const/4 v6, 0x2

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
