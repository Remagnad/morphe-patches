.class public final Lhj/j0;
.super Landroidx/recyclerview/widget/t2;
.source "SourceFile"


# instance fields
.field public final e:Landroid/view/View;

.field public h:Lcom/honeyspace/sdk/Honey;

.field public final i:Landroid/widget/FrameLayout;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .locals 1

    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/t2;-><init>(Landroid/view/View;)V

    iput-object p1, p0, Lhj/j0;->e:Landroid/view/View;

    const v0, 0x7f0a015a

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const-string v0, "view.findViewById(R.id.container)"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/widget/FrameLayout;

    iput-object p1, p0, Lhj/j0;->i:Landroid/widget/FrameLayout;

    return-void
.end method
