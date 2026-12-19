.class public final synthetic Lhc/w2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnDragListener;


# instance fields
.field public final synthetic e:Lcom/honeyspace/ui/common/NoScrollRecyclerView;

.field public final synthetic h:Lhc/k3;


# direct methods
.method public synthetic constructor <init>(Lcom/honeyspace/ui/common/NoScrollRecyclerView;Lhc/k3;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lhc/w2;->e:Lcom/honeyspace/ui/common/NoScrollRecyclerView;

    iput-object p2, p0, Lhc/w2;->h:Lhc/k3;

    return-void
.end method


# virtual methods
.method public final onDrag(Landroid/view/View;Landroid/view/DragEvent;)Z
    .locals 3

    iget-object p1, p0, Lhc/w2;->e:Lcom/honeyspace/ui/common/NoScrollRecyclerView;

    const-string v0, "$this_run"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lhc/w2;->h:Lhc/k3;

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/view/DragEvent;->getAction()I

    move-result v0

    const/4 v1, 0x4

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    invoke-static {p1}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object p1

    invoke-virtual {p1}, Ly0/b1;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    const-string v1, "null cannot be cast to non-null type android.widget.FrameLayout"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/FrameLayout;

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lhc/e;->i:Lic/a;

    if-eqz p0, :cond_1

    invoke-interface {p0, p2}, Lic/a;->a(Landroid/view/DragEvent;)Z

    move-result v2

    :cond_1
    return v2
.end method
