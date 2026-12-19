.class public final synthetic Lhk/n;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lhk/o;


# direct methods
.method public synthetic constructor <init>(Lhk/o;I)V
    .locals 0

    iput p2, p0, Lhk/n;->e:I

    iput-object p1, p0, Lhk/n;->h:Lhk/o;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onDismiss(Landroid/content/DialogInterface;)V
    .locals 0

    iget p1, p0, Lhk/n;->e:I

    iget-object p0, p0, Lhk/n;->h:Lhk/o;

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-interface {p0}, Lhk/o;->onDismiss()V

    return-void

    :goto_0
    invoke-interface {p0}, Lhk/o;->onDismiss()V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
