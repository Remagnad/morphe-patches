.class public final Lf/z;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/appcompat/widget/m1;
.implements Lf/c;
.implements Lk/y;


# instance fields
.field public final synthetic e:Lf/l0;


# direct methods
.method public synthetic constructor <init>(Lf/l0;)V
    .locals 0

    iput-object p1, p0, Lf/z;->e:Lf/l0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final b(Lk/l;Z)V
    .locals 8

    invoke-virtual {p1}, Lk/l;->k()Lk/l;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eq v0, p1, :cond_0

    move v3, v2

    goto :goto_0

    :cond_0
    move v3, v1

    :goto_0
    if-eqz v3, :cond_1

    move-object p1, v0

    :cond_1
    iget-object p0, p0, Lf/z;->e:Lf/l0;

    iget-object v4, p0, Lf/l0;->R:[Lf/k0;

    if-eqz v4, :cond_2

    array-length v5, v4

    goto :goto_1

    :cond_2
    move v5, v1

    :goto_1
    if-ge v1, v5, :cond_4

    aget-object v6, v4, v1

    if-eqz v6, :cond_3

    iget-object v7, v6, Lf/k0;->h:Lk/l;

    if-ne v7, p1, :cond_3

    goto :goto_2

    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_4
    const/4 v6, 0x0

    :goto_2
    if-eqz v6, :cond_6

    if-eqz v3, :cond_5

    iget p1, v6, Lf/k0;->a:I

    invoke-virtual {p0, p1, v6, v0}, Lf/l0;->t(ILf/k0;Lk/l;)V

    invoke-virtual {p0, v6, v2}, Lf/l0;->v(Lf/k0;Z)V

    goto :goto_3

    :cond_5
    invoke-virtual {p0, v6, p2}, Lf/l0;->v(Lf/k0;Z)V

    :cond_6
    :goto_3
    return-void
.end method

.method public final g(Lk/l;)Z
    .locals 1

    invoke-virtual {p1}, Lk/l;->k()Lk/l;

    move-result-object v0

    if-ne p1, v0, :cond_0

    iget-object p0, p0, Lf/z;->e:Lf/l0;

    iget-boolean v0, p0, Lf/l0;->L:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lf/l0;->D()Landroid/view/Window$Callback;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-boolean p0, p0, Lf/l0;->W:Z

    if-nez p0, :cond_0

    const/16 p0, 0x6c

    invoke-interface {v0, p0, p1}, Landroid/view/Window$Callback;->onMenuOpened(ILandroid/view/Menu;)Z

    :cond_0
    const/4 p0, 0x1

    return p0
.end method
