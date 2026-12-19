.class public final Lr3/e0;
.super Lr3/s;
.source "SourceFile"


# instance fields
.field public final synthetic e:Landroid/view/ViewGroup;

.field public final synthetic h:Landroid/view/View;

.field public final synthetic i:Landroid/view/View;

.field public final synthetic j:Lr3/i;


# direct methods
.method public constructor <init>(Lr3/i;Landroid/view/ViewGroup;Landroid/view/View;Landroid/view/View;)V
    .locals 0

    iput-object p1, p0, Lr3/e0;->j:Lr3/i;

    iput-object p2, p0, Lr3/e0;->e:Landroid/view/ViewGroup;

    iput-object p3, p0, Lr3/e0;->h:Landroid/view/View;

    iput-object p4, p0, Lr3/e0;->i:Landroid/view/View;

    invoke-direct {p0}, Lr3/s;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 1

    iget-object v0, p0, Lr3/e0;->e:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getOverlay()Landroid/view/ViewGroupOverlay;

    move-result-object v0

    iget-object p0, p0, Lr3/e0;->h:Landroid/view/View;

    invoke-virtual {v0, p0}, Landroid/view/ViewGroupOverlay;->remove(Landroid/view/View;)V

    return-void
.end method

.method public final c(Lr3/r;)V
    .locals 3

    const/4 v0, 0x0

    iget-object v1, p0, Lr3/e0;->i:Landroid/view/View;

    const v2, 0x7f0a044b

    invoke-virtual {v1, v2, v0}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    iget-object v0, p0, Lr3/e0;->e:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getOverlay()Landroid/view/ViewGroupOverlay;

    move-result-object v0

    iget-object v1, p0, Lr3/e0;->h:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroupOverlay;->remove(Landroid/view/View;)V

    invoke-virtual {p1, p0}, Lr3/r;->w(Lr3/q;)V

    return-void
.end method

.method public final d()V
    .locals 2

    iget-object v0, p0, Lr3/e0;->h:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-nez v1, :cond_0

    iget-object p0, p0, Lr3/e0;->e:Landroid/view/ViewGroup;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getOverlay()Landroid/view/ViewGroupOverlay;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/view/ViewGroupOverlay;->add(Landroid/view/View;)V

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lr3/e0;->j:Lr3/i;

    invoke-virtual {p0}, Lr3/r;->d()V

    :goto_0
    return-void
.end method
