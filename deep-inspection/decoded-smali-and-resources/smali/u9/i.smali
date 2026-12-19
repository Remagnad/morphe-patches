.class public final synthetic Lu9/i;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lu9/c;


# direct methods
.method public synthetic constructor <init>(Lu9/c;I)V
    .locals 0

    iput p2, p0, Lu9/i;->e:I

    iput-object p1, p0, Lu9/i;->h:Lu9/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 3

    iget v0, p0, Lu9/i;->e:I

    const-string v1, "it"

    const-string v2, "$item"

    iget-object p0, p0, Lu9/i;->h:Lu9/c;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    sget v0, Lv9/d;->i:I

    invoke-static {p0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lu9/c;->z:Ljava/util/ArrayList;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lum/c;

    invoke-static {p1, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p0, p1}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :pswitch_1
    sget p1, Lu9/a;->l:I

    const-string p1, "$cardItem"

    invoke-static {p0, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lu9/c;->w:Lum/a;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lum/a;->invoke()Ljava/lang/Object;

    :cond_0
    return-void

    :goto_0
    sget v0, Lv9/d;->i:I

    invoke-static {p0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lu9/c;->z:Ljava/util/ArrayList;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lum/c;

    invoke-static {p1, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p0, p1}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
