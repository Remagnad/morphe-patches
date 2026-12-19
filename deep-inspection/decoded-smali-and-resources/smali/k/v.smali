.class public final Lk/v;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/widget/PopupWindow$OnDismissListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, Lk/v;->e:I

    iput-object p2, p0, Lk/v;->h:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onDismiss()V
    .locals 1

    iget v0, p0, Lk/v;->e:I

    iget-object p0, p0, Lk/v;->h:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p0, Lk/x;

    invoke-virtual {p0}, Lk/x;->c()V

    return-void

    :goto_0
    check-cast p0, Landroidx/appcompat/widget/f2;

    iget-object p0, p0, Landroidx/appcompat/widget/f2;->e:Landroidx/appcompat/widget/d2;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Landroidx/appcompat/widget/d2;->a()V

    :cond_0
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
