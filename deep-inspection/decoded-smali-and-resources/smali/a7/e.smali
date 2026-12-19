.class public final La7/e;
.super La7/m;
.source "SourceFile"


# instance fields
.field public final synthetic e:I


# direct methods
.method public synthetic constructor <init>(La7/l;I)V
    .locals 0

    iput p2, p0, La7/e;->e:I

    invoke-direct {p0, p1}, La7/m;-><init>(La7/l;)V

    return-void
.end method


# virtual methods
.method public final r()V
    .locals 1

    iget v0, p0, La7/e;->e:I

    packed-switch v0, :pswitch_data_0

    return-void

    :pswitch_0
    iget-object p0, p0, La7/m;->b:La7/l;

    const/4 v0, 0x0

    iput-object v0, p0, La7/l;->s:Landroid/view/View$OnLongClickListener;

    iget-object p0, p0, La7/l;->m:Lcom/google/android/material/internal/CheckableImageButton;

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    invoke-static {p0, v0}, Lxn/s;->d0(Lcom/google/android/material/internal/CheckableImageButton;Landroid/view/View$OnLongClickListener;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
