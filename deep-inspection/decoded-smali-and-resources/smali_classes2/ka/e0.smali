.class public final synthetic Lka/e0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lcom/honeyspace/ui/common/tips/TipPopup;


# direct methods
.method public synthetic constructor <init>(Lcom/honeyspace/ui/common/tips/TipPopup;I)V
    .locals 0

    iput p2, p0, Lka/e0;->e:I

    iput-object p1, p0, Lka/e0;->h:Lcom/honeyspace/ui/common/tips/TipPopup;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 2

    iget p1, p0, Lka/e0;->e:I

    const/4 v0, 0x0

    iget-object p0, p0, Lka/e0;->h:Lcom/honeyspace/ui/common/tips/TipPopup;

    const-string v1, "$this_apply"

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/tips/TipPopup;->dismiss(Z)V

    return-void

    :goto_0
    sget p1, Leb/u1;->q:I

    invoke-static {p0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/tips/TipPopup;->dismiss(Z)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
