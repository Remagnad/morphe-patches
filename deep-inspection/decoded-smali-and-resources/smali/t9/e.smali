.class public final Lt9/e;
.super Lt9/d;
.source "SourceFile"


# instance fields
.field public final synthetic h:I


# direct methods
.method public constructor <init>(Ld9/g;)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lt9/e;->h:I

    .line 1
    invoke-virtual {p1}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object p1

    const-string v0, "binding.root"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lt9/d;-><init>(Landroid/view/View;)V

    return-void
.end method

.method public constructor <init>(Ld9/o;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Lt9/e;->h:I

    .line 2
    invoke-virtual {p1}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object p1

    const-string v0, "binding.root"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lt9/d;-><init>(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public final r(Lt9/a;Lkotlinx/coroutines/CoroutineScope;)V
    .locals 0

    iget p0, p0, Lt9/e;->h:I

    const-string p2, "card"

    packed-switch p0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p1, p2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void

    :goto_0
    invoke-static {p1, p2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
