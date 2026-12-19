.class public final Lka/d;
.super Landroidx/recyclerview/widget/t2;
.source "SourceFile"


# instance fields
.field public final e:Lga/a;


# direct methods
.method public constructor <init>(Lga/a;)V
    .locals 1

    invoke-virtual {p1}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v0

    invoke-direct {p0, v0}, Landroidx/recyclerview/widget/t2;-><init>(Landroid/view/View;)V

    iput-object p1, p0, Lka/d;->e:Lga/a;

    return-void
.end method
