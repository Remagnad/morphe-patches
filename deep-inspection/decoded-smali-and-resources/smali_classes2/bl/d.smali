.class public final Lbl/d;
.super Lbl/a;
.source "SourceFile"


# instance fields
.field public final synthetic p:I


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;I)V
    .locals 0

    iput p2, p0, Lbl/d;->p:I

    invoke-direct {p0, p1}, Lbl/a;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public final a(II)V
    .locals 6

    iget v0, p0, Lbl/d;->p:I

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/high16 v4, 0x43340000    # 180.0f

    iget v5, p0, Lbl/a;->n:I

    packed-switch v0, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    invoke-super {p0, p1, p2}, Lbl/a;->a(II)V

    if-le p1, v5, :cond_0

    iget-boolean p2, p0, Lbl/a;->m:Z

    if-nez p2, :cond_0

    iget-object p1, p0, Lbl/a;->c:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, v4}, Landroid/view/View;->setRotation(F)V

    iput-boolean v3, p0, Lbl/a;->m:Z

    goto :goto_0

    :cond_0
    iget-boolean p2, p0, Lbl/a;->m:Z

    if-eqz p2, :cond_1

    if-ge p1, v5, :cond_1

    iget-object p1, p0, Lbl/a;->c:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, v2}, Landroid/view/View;->setRotation(F)V

    iput-boolean v1, p0, Lbl/a;->m:Z

    :cond_1
    :goto_0
    return-void

    :goto_1
    invoke-super {p0, p1, p2}, Lbl/a;->a(II)V

    if-ge p1, v5, :cond_2

    iget-boolean p2, p0, Lbl/a;->m:Z

    if-nez p2, :cond_2

    iget-object p1, p0, Lbl/a;->c:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, v4}, Landroid/view/View;->setRotation(F)V

    iput-boolean v3, p0, Lbl/a;->m:Z

    goto :goto_2

    :cond_2
    iget-boolean p2, p0, Lbl/a;->m:Z

    if-eqz p2, :cond_3

    if-le p1, v5, :cond_3

    iget-object p1, p0, Lbl/a;->c:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, v2}, Landroid/view/View;->setRotation(F)V

    iput-boolean v1, p0, Lbl/a;->m:Z

    :cond_3
    :goto_2
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
