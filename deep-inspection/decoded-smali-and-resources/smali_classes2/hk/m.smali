.class public final synthetic Lhk/m;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lhk/o;


# direct methods
.method public synthetic constructor <init>(Lhk/o;I)V
    .locals 0

    iput p2, p0, Lhk/m;->e:I

    iput-object p1, p0, Lhk/m;->h:Lhk/o;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    iget p2, p0, Lhk/m;->e:I

    const/4 v0, 0x0

    const/4 v1, 0x1

    iget-object p0, p0, Lhk/m;->h:Lhk/o;

    packed-switch p2, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    if-eqz p1, :cond_0

    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    :cond_0
    invoke-interface {p0, v1}, Lhk/o;->getClickedBtn(Z)V

    return-void

    :pswitch_1
    if-eqz p1, :cond_1

    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    :cond_1
    invoke-interface {p0, v0}, Lhk/o;->getClickedBtn(Z)V

    return-void

    :pswitch_2
    if-eqz p1, :cond_2

    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    :cond_2
    invoke-interface {p0, v1}, Lhk/o;->getClickedBtn(Z)V

    return-void

    :goto_0
    if-eqz p1, :cond_3

    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    :cond_3
    invoke-interface {p0, v0}, Lhk/o;->getClickedBtn(Z)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
