.class public final Landroidx/appcompat/widget/i;
.super Lk/x;
.source "SourceFile"


# instance fields
.field public final synthetic n:I

.field public final synthetic o:Landroidx/appcompat/widget/n;


# direct methods
.method public constructor <init>(Landroidx/appcompat/widget/n;Landroid/content/Context;Lk/f0;Landroid/view/View;)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Landroidx/appcompat/widget/i;->n:I

    .line 8
    iput-object p1, p0, Landroidx/appcompat/widget/i;->o:Landroidx/appcompat/widget/n;

    .line 9
    invoke-direct {p0, p2, p3, p4, v0}, Lk/x;-><init>(Landroid/content/Context;Lk/l;Landroid/view/View;Z)V

    .line 10
    iget-object p2, p3, Lk/f0;->A:Lk/n;

    .line 11
    invoke-virtual {p2}, Lk/n;->f()Z

    move-result p2

    if-nez p2, :cond_1

    .line 12
    iget-object p2, p1, Landroidx/appcompat/widget/n;->o:Landroidx/appcompat/widget/l;

    if-nez p2, :cond_0

    .line 13
    iget-object p2, p1, Landroidx/appcompat/widget/n;->n:Lk/b0;

    .line 14
    check-cast p2, Landroid/view/View;

    .line 15
    :cond_0
    iput-object p2, p0, Lk/x;->f:Landroid/view/View;

    .line 16
    :cond_1
    iget-object p1, p1, Landroidx/appcompat/widget/n;->C:Lf/u0;

    .line 17
    iput-object p1, p0, Lk/x;->i:Lk/y;

    .line 18
    iget-object p0, p0, Lk/x;->j:Lk/e0;

    if-eqz p0, :cond_2

    .line 19
    iput-object p1, p0, Lk/e0;->x:Lk/y;

    :cond_2
    return-void
.end method

.method public constructor <init>(Landroidx/appcompat/widget/n;Landroid/content/Context;Lk/l;Landroidx/appcompat/widget/l;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Landroidx/appcompat/widget/i;->n:I

    .line 1
    iput-object p1, p0, Landroidx/appcompat/widget/i;->o:Landroidx/appcompat/widget/n;

    .line 2
    invoke-direct {p0, p2, p3, p4, v0}, Lk/x;-><init>(Landroid/content/Context;Lk/l;Landroid/view/View;Z)V

    const p2, 0x800005

    .line 3
    iput p2, p0, Lk/x;->g:I

    .line 4
    iget-object p1, p1, Landroidx/appcompat/widget/n;->C:Lf/u0;

    .line 5
    iput-object p1, p0, Lk/x;->i:Lk/y;

    .line 6
    iget-object p0, p0, Lk/x;->j:Lk/e0;

    if-eqz p0, :cond_0

    .line 7
    iput-object p1, p0, Lk/e0;->x:Lk/y;

    :cond_0
    return-void
.end method


# virtual methods
.method public final c()V
    .locals 4

    iget v0, p0, Landroidx/appcompat/widget/i;->n:I

    iget-object v1, p0, Landroidx/appcompat/widget/i;->o:Landroidx/appcompat/widget/n;

    const/4 v2, 0x0

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iput-object v2, v1, Landroidx/appcompat/widget/n;->z:Landroidx/appcompat/widget/i;

    invoke-super {p0}, Lk/x;->c()V

    return-void

    :goto_0
    iget-object v0, v1, Landroidx/appcompat/widget/n;->i:Lk/l;

    if-eqz v0, :cond_0

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Lk/l;->c(Z)V

    :cond_0
    iput-object v2, v1, Landroidx/appcompat/widget/n;->y:Landroidx/appcompat/widget/i;

    invoke-super {p0}, Lk/x;->c()V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
