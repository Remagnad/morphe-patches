.class public final Lof/p1;
.super Lof/n1;
.source "SourceFile"


# direct methods
.method public constructor <init>(Lkf/c;)V
    .locals 1

    invoke-virtual {p1}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object p1

    const-string v0, "binding.root"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lof/n1;-><init>(Landroid/view/View;)V

    return-void
.end method
