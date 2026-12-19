.class public final Lp2/b;
.super Landroidx/picker/features/observable/e;
.source "SourceFile"


# instance fields
.field public final synthetic b:I


# direct methods
.method public synthetic constructor <init>(Ln2/d;I)V
    .locals 0

    iput p2, p0, Lp2/b;->b:I

    invoke-direct {p0, p1}, Landroidx/picker/features/observable/e;-><init>(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public final a(Lbn/o;)Ljava/lang/Object;
    .locals 2

    iget v0, p0, Lp2/b;->b:I

    const-string v1, "prop"

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Landroidx/picker/features/observable/e;->a:Ljava/lang/Object;

    check-cast p0, Ln2/d;

    invoke-interface {p0}, Ln2/d;->j()Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    :goto_0
    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Landroidx/picker/features/observable/e;->a:Ljava/lang/Object;

    check-cast p0, Ln2/d;

    invoke-interface {p0}, Ln2/d;->getIcon()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final b(Lbn/o;Ljava/lang/Object;)V
    .locals 2

    iget v0, p0, Lp2/b;->b:I

    const-string v1, "prop"

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Landroidx/picker/features/observable/e;->a:Ljava/lang/Object;

    check-cast p0, Ln2/d;

    invoke-interface {p0, p2}, Ln2/d;->b(Z)V

    return-void

    :goto_0
    check-cast p2, Landroid/graphics/drawable/Drawable;

    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Landroidx/picker/features/observable/e;->a:Ljava/lang/Object;

    check-cast p0, Ln2/d;

    invoke-interface {p0, p2}, Ln2/d;->setIcon(Landroid/graphics/drawable/Drawable;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
