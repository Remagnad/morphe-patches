.class public final Lr3/d;
.super Lr3/s;
.source "SourceFile"


# instance fields
.field public e:Z

.field public final synthetic h:Landroid/view/ViewGroup;


# direct methods
.method public constructor <init>(Landroid/view/ViewGroup;)V
    .locals 0

    iput-object p1, p0, Lr3/d;->h:Landroid/view/ViewGroup;

    invoke-direct {p0}, Lr3/s;-><init>()V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lr3/d;->e:Z

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 1

    iget-object p0, p0, Lr3/d;->h:Landroid/view/ViewGroup;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->suppressLayout(Z)V

    return-void
.end method

.method public final b()V
    .locals 2

    iget-object v0, p0, Lr3/d;->h:Landroid/view/ViewGroup;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->suppressLayout(Z)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lr3/d;->e:Z

    return-void
.end method

.method public final c(Lr3/r;)V
    .locals 2

    iget-boolean v0, p0, Lr3/d;->e:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lr3/d;->h:Landroid/view/ViewGroup;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->suppressLayout(Z)V

    :cond_0
    invoke-virtual {p1, p0}, Lr3/r;->w(Lr3/q;)V

    return-void
.end method

.method public final d()V
    .locals 1

    iget-object p0, p0, Lr3/d;->h:Landroid/view/ViewGroup;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->suppressLayout(Z)V

    return-void
.end method
