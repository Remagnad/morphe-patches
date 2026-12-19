.class public final Lf/w0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lk/y;


# instance fields
.field public e:Z

.field public final h:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lcom/google/android/material/bottomsheet/BottomSheetBehavior;Z)V
    .locals 0

    .line 4
    iput-object p1, p0, Lf/w0;->h:Ljava/lang/Object;

    iput-boolean p2, p0, Lf/w0;->e:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lf/x0;)V
    .locals 0

    .line 3
    iput-object p1, p0, Lf/w0;->h:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lln/c;Lln/f;)V
    .locals 1

    const-string v0, "configuration"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "reader"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lf/w0;->h:Ljava/lang/Object;

    .line 2
    iget-boolean p1, p1, Lln/c;->c:Z

    iput-boolean p1, p0, Lf/w0;->e:Z

    return-void
.end method


# virtual methods
.method public final a()Lkn/j;
    .locals 10

    iget-object v0, p0, Lf/w0;->h:Ljava/lang/Object;

    check-cast v0, Lln/f;

    invoke-virtual {v0}, Lln/f;->f()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_16

    iget-byte v1, v0, Lln/f;->b:B

    const/4 v3, 0x0

    if-eqz v1, :cond_15

    const/4 v4, 0x1

    if-eq v1, v4, :cond_14

    const-string v5, "Unexpected leading comma"

    const/4 v6, 0x4

    const/4 v7, 0x6

    if-eq v1, v7, :cond_9

    const/16 v7, 0x8

    if-eq v1, v7, :cond_1

    const/16 p0, 0xa

    if-ne v1, p0, :cond_0

    sget-object p0, Lkn/o;->INSTANCE:Lkn/o;

    invoke-virtual {v0}, Lln/f;->g()V

    goto/16 :goto_7

    :cond_0
    const-string p0, "Can\'t begin reading element, unexpected token"

    invoke-static {v0, p0}, Lln/f;->d(Lln/f;Ljava/lang/String;)V

    throw v2

    :cond_1
    if-ne v1, v7, :cond_8

    invoke-virtual {v0}, Lln/f;->g()V

    iget-byte v1, v0, Lln/f;->b:B

    if-eq v1, v6, :cond_2

    move v1, v4

    goto :goto_0

    :cond_2
    move v1, v3

    :goto_0
    iget v7, v0, Lln/f;->a:I

    if-eqz v1, :cond_7

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    :goto_1
    move v5, v3

    :goto_2
    invoke-virtual {v0}, Lln/f;->f()Z

    move-result v7

    if-eqz v7, :cond_5

    invoke-virtual {p0}, Lf/w0;->a()Lkn/j;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-byte v5, v0, Lln/f;->b:B

    if-eq v5, v6, :cond_4

    const/16 v7, 0x9

    if-ne v5, v7, :cond_3

    goto :goto_1

    :cond_3
    iget p0, v0, Lln/f;->c:I

    const-string v1, "Expected end of the array or comma"

    invoke-virtual {v0, p0, v1}, Lln/f;->c(ILjava/lang/String;)V

    throw v2

    :cond_4
    invoke-virtual {v0}, Lln/f;->g()V

    move v5, v4

    goto :goto_2

    :cond_5
    xor-int/lit8 p0, v5, 0x1

    iget v3, v0, Lln/f;->a:I

    if-eqz p0, :cond_6

    invoke-virtual {v0}, Lln/f;->g()V

    new-instance p0, Lkn/d;

    invoke-direct {p0, v1}, Lkn/d;-><init>(Ljava/util/List;)V

    goto/16 :goto_7

    :cond_6
    const-string p0, "Unexpected trailing comma"

    invoke-virtual {v0, v3, p0}, Lln/f;->c(ILjava/lang/String;)V

    throw v2

    :cond_7
    invoke-virtual {v0, v7, v5}, Lln/f;->c(ILjava/lang/String;)V

    throw v2

    :cond_8
    iget p0, v0, Lln/f;->c:I

    const-string v1, "Expected start of the array"

    invoke-virtual {v0, p0, v1}, Lln/f;->c(ILjava/lang/String;)V

    throw v2

    :cond_9
    if-ne v1, v7, :cond_13

    invoke-virtual {v0}, Lln/f;->g()V

    iget-byte v1, v0, Lln/f;->b:B

    if-eq v1, v6, :cond_a

    move v1, v4

    goto :goto_3

    :cond_a
    move v1, v3

    :goto_3
    iget v7, v0, Lln/f;->a:I

    if-eqz v1, :cond_12

    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    :goto_4
    move v5, v3

    :goto_5
    invoke-virtual {v0}, Lln/f;->f()Z

    move-result v7

    const/4 v8, 0x7

    if-eqz v7, :cond_f

    iget-boolean v5, p0, Lf/w0;->e:Z

    if-eqz v5, :cond_b

    invoke-virtual {v0}, Lln/f;->h()Ljava/lang/String;

    move-result-object v5

    goto :goto_6

    :cond_b
    invoke-virtual {v0}, Lln/f;->j()Ljava/lang/String;

    move-result-object v5

    :goto_6
    iget-byte v7, v0, Lln/f;->b:B

    const/4 v9, 0x5

    if-ne v7, v9, :cond_e

    invoke-virtual {v0}, Lln/f;->g()V

    invoke-virtual {p0}, Lf/w0;->a()Lkn/j;

    move-result-object v7

    invoke-interface {v1, v5, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-byte v5, v0, Lln/f;->b:B

    if-eq v5, v6, :cond_d

    if-ne v5, v8, :cond_c

    goto :goto_4

    :cond_c
    iget p0, v0, Lln/f;->c:I

    const-string v1, "Expected end of the object or comma"

    invoke-virtual {v0, p0, v1}, Lln/f;->c(ILjava/lang/String;)V

    throw v2

    :cond_d
    invoke-virtual {v0}, Lln/f;->g()V

    move v5, v4

    goto :goto_5

    :cond_e
    iget p0, v0, Lln/f;->c:I

    const-string v1, "Expected \':\'"

    invoke-virtual {v0, p0, v1}, Lln/f;->c(ILjava/lang/String;)V

    throw v2

    :cond_f
    if-nez v5, :cond_10

    iget-byte p0, v0, Lln/f;->b:B

    if-ne p0, v8, :cond_10

    move v3, v4

    :cond_10
    iget p0, v0, Lln/f;->a:I

    if-eqz v3, :cond_11

    invoke-virtual {v0}, Lln/f;->g()V

    new-instance p0, Lkn/r;

    invoke-direct {p0, v1}, Lkn/r;-><init>(Ljava/util/Map;)V

    goto :goto_7

    :cond_11
    const-string v1, "Expected end of the object"

    invoke-virtual {v0, p0, v1}, Lln/f;->c(ILjava/lang/String;)V

    throw v2

    :cond_12
    invoke-virtual {v0, v7, v5}, Lln/f;->c(ILjava/lang/String;)V

    throw v2

    :cond_13
    iget p0, v0, Lln/f;->c:I

    const-string v1, "Expected start of the object"

    invoke-virtual {v0, p0, v1}, Lln/f;->c(ILjava/lang/String;)V

    throw v2

    :cond_14
    invoke-virtual {p0, v4}, Lf/w0;->c(Z)Lkn/m;

    move-result-object p0

    goto :goto_7

    :cond_15
    invoke-virtual {p0, v3}, Lf/w0;->c(Z)Lkn/m;

    move-result-object p0

    :goto_7
    return-object p0

    :cond_16
    const-string p0, "Can\'t begin reading value from here"

    invoke-static {v0, p0}, Lln/f;->d(Lln/f;Ljava/lang/String;)V

    throw v2
.end method

.method public final b(Lk/l;Z)V
    .locals 2

    iget-boolean p2, p0, Lf/w0;->e:Z

    if-eqz p2, :cond_0

    return-void

    :cond_0
    const/4 p2, 0x1

    iput-boolean p2, p0, Lf/w0;->e:Z

    iget-object p2, p0, Lf/w0;->h:Ljava/lang/Object;

    check-cast p2, Lf/x0;

    iget-object v0, p2, Lf/x0;->a:Landroidx/appcompat/widget/s4;

    iget-object v0, v0, Landroidx/appcompat/widget/s4;->a:Landroidx/appcompat/widget/Toolbar;

    iget-object v0, v0, Landroidx/appcompat/widget/Toolbar;->e:Landroidx/appcompat/widget/ActionMenuView;

    if-eqz v0, :cond_1

    iget-object v0, v0, Landroidx/appcompat/widget/ActionMenuView;->z:Landroidx/appcompat/widget/n;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroidx/appcompat/widget/n;->h()Z

    iget-object v0, v0, Landroidx/appcompat/widget/n;->z:Landroidx/appcompat/widget/i;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lk/x;->b()Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v0, v0, Lk/x;->j:Lk/e0;

    invoke-virtual {v0}, Lk/e0;->dismiss()V

    :cond_1
    iget-object p2, p2, Lf/x0;->b:Landroid/view/Window$Callback;

    const/16 v0, 0x6c

    invoke-interface {p2, v0, p1}, Landroid/view/Window$Callback;->onPanelClosed(ILandroid/view/Menu;)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lf/w0;->e:Z

    return-void
.end method

.method public final c(Z)Lkn/m;
    .locals 1

    iget-boolean v0, p0, Lf/w0;->e:Z

    iget-object p0, p0, Lf/w0;->h:Ljava/lang/Object;

    if-eqz v0, :cond_0

    check-cast p0, Lln/f;

    invoke-virtual {p0}, Lln/f;->h()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    check-cast p0, Lln/f;

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Lln/f;->j()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Lln/f;->h()Ljava/lang/String;

    move-result-object p0

    :goto_0
    new-instance v0, Lkn/m;

    invoke-direct {v0, p0, p1}, Lkn/m;-><init>(Ljava/lang/Object;Z)V

    return-object v0
.end method

.method public final g(Lk/l;)Z
    .locals 1

    iget-object p0, p0, Lf/w0;->h:Ljava/lang/Object;

    check-cast p0, Lf/x0;

    iget-object p0, p0, Lf/x0;->b:Landroid/view/Window$Callback;

    const/16 v0, 0x6c

    invoke-interface {p0, v0, p1}, Landroid/view/Window$Callback;->onMenuOpened(ILandroid/view/Menu;)Z

    const/4 p0, 0x1

    return p0
.end method
