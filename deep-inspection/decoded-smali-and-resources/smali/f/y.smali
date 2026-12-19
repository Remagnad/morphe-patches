.class public final Lf/y;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ly0/x;
.implements Landroidx/appcompat/widget/d1;
.implements Lk/y;


# instance fields
.field public final synthetic e:Lf/l0;


# direct methods
.method public synthetic constructor <init>(Lf/l0;)V
    .locals 0

    iput-object p1, p0, Lf/y;->e:Lf/l0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final b(Lk/l;Z)V
    .locals 0

    iget-object p0, p0, Lf/y;->e:Lf/l0;

    invoke-virtual {p0, p1}, Lf/l0;->u(Lk/l;)V

    return-void
.end method

.method public final f(Landroid/view/View;Ly0/y1;)Ly0/y1;
    .locals 4

    invoke-virtual {p2}, Ly0/y1;->d()I

    move-result v0

    iget-object p0, p0, Lf/y;->e:Lf/l0;

    const/4 v1, 0x0

    invoke-virtual {p0, p2, v1}, Lf/l0;->M(Ly0/y1;Landroid/graphics/Rect;)I

    move-result p0

    if-eq v0, p0, :cond_0

    invoke-virtual {p2}, Ly0/y1;->b()I

    move-result v0

    invoke-virtual {p2}, Ly0/y1;->c()I

    move-result v1

    invoke-virtual {p2}, Ly0/y1;->a()I

    move-result v2

    new-instance v3, Ly0/p1;

    invoke-direct {v3, p2}, Ly0/p1;-><init>(Ly0/y1;)V

    invoke-static {v0, p0, v1, v2}, Lr0/c;->a(IIII)Lr0/c;

    move-result-object p0

    invoke-virtual {v3, p0}, Ly0/o1;->d(Lr0/c;)V

    invoke-virtual {v3}, Ly0/o1;->b()Ly0/y1;

    move-result-object p2

    :cond_0
    invoke-static {p1, p2}, Ly0/y0;->g(Landroid/view/View;Ly0/y1;)Ly0/y1;

    move-result-object p0

    return-object p0
.end method

.method public final g(Lk/l;)Z
    .locals 1

    iget-object p0, p0, Lf/y;->e:Lf/l0;

    invoke-virtual {p0}, Lf/l0;->D()Landroid/view/Window$Callback;

    move-result-object p0

    if-eqz p0, :cond_0

    const/16 v0, 0x6c

    invoke-interface {p0, v0, p1}, Landroid/view/Window$Callback;->onMenuOpened(ILandroid/view/Menu;)Z

    :cond_0
    const/4 p0, 0x1

    return p0
.end method
