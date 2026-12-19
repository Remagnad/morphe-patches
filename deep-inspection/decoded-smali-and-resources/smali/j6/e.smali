.class public final Lj6/e;
.super Lj6/b;
.source "SourceFile"


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, Lj6/e;->a:I

    iput-object p2, p0, Lj6/e;->b:Ljava/lang/Object;

    invoke-direct {p0}, Lj6/b;-><init>()V

    return-void
.end method


# virtual methods
.method public final b(Landroid/view/View;)V
    .locals 0

    return-void
.end method

.method public final c(ILandroid/view/View;)V
    .locals 1

    iget p2, p0, Lj6/e;->a:I

    iget-object p0, p0, Lj6/e;->b:Ljava/lang/Object;

    const/4 v0, 0x5

    packed-switch p2, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    if-ne p1, v0, :cond_0

    check-cast p0, Lj6/g;

    invoke-virtual {p0}, Lj6/g;->cancel()V

    :cond_0
    return-void

    :goto_0
    if-ne p1, v0, :cond_1

    check-cast p0, Lcom/google/android/material/bottomsheet/BottomSheetDialogFragment;

    sget p1, Lcom/google/android/material/bottomsheet/BottomSheetDialogFragment;->e:I

    invoke-virtual {p0}, Lcom/google/android/material/bottomsheet/BottomSheetDialogFragment;->l()V

    :cond_1
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
