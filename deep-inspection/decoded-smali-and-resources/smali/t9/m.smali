.class public final Lt9/m;
.super Lt9/d;
.source "SourceFile"


# static fields
.field public static final synthetic i:I


# instance fields
.field public final h:Ld9/q;


# direct methods
.method public constructor <init>(Ld9/q;)V
    .locals 2

    invoke-virtual {p1}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v0

    const-string v1, "binding.root"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lt9/d;-><init>(Landroid/view/View;)V

    iput-object p1, p0, Lt9/m;->h:Ld9/q;

    return-void
.end method


# virtual methods
.method public final r(Lt9/a;Lkotlinx/coroutines/CoroutineScope;)V
    .locals 2

    const-string p2, "card"

    invoke-static {p1, p2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p2, p0, Lt9/m;->h:Ld9/q;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Le2/a;

    const/16 v1, 0xa

    invoke-direct {v0, v1, p1}, Le2/a;-><init>(ILjava/lang/Object;)V

    iget-object p1, p2, Ld9/q;->e:Landroid/widget/Button;

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p0, p0, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    const-string p2, "itemView.context"

    invoke-static {p0, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Lk9/c;->d0(Landroid/content/Context;)Z

    move-result p0

    invoke-virtual {p1, p0}, Landroid/widget/Button;->semSetButtonShapeEnabled(Z)V

    return-void
.end method
