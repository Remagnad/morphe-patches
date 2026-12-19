.class public final Lhc/z1;
.super Landroidx/recyclerview/widget/t2;
.source "SourceFile"


# instance fields
.field public final e:Lec/g;

.field public h:I


# direct methods
.method public constructor <init>(Lec/g;)V
    .locals 1

    invoke-virtual {p1}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v0

    invoke-direct {p0, v0}, Landroidx/recyclerview/widget/t2;-><init>(Landroid/view/View;)V

    iput-object p1, p0, Lhc/z1;->e:Lec/g;

    const/4 p1, -0x1

    iput p1, p0, Lhc/z1;->h:I

    return-void
.end method
