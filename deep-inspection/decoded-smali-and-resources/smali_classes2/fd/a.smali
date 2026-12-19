.class public final Lfd/a;
.super Landroidx/recyclerview/widget/t2;
.source "SourceFile"


# instance fields
.field public final e:Lbd/i;


# direct methods
.method public constructor <init>(Lbd/i;)V
    .locals 1

    invoke-virtual {p1}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v0

    invoke-direct {p0, v0}, Landroidx/recyclerview/widget/t2;-><init>(Landroid/view/View;)V

    iput-object p1, p0, Lfd/a;->e:Lbd/i;

    return-void
.end method
