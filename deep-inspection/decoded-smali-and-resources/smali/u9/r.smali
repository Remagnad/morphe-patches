.class public final Lu9/r;
.super Lu9/h;
.source "SourceFile"


# instance fields
.field public final synthetic j:I

.field public final k:Ld9/r0;


# direct methods
.method public constructor <init>(Ld9/r0;I)V
    .locals 1

    iput p2, p0, Lu9/r;->j:I

    const/4 v0, 0x1

    if-eq p2, v0, :cond_0

    invoke-direct {p0, p1}, Lu9/h;-><init>(Landroidx/databinding/ViewDataBinding;)V

    iput-object p1, p0, Lu9/r;->k:Ld9/r0;

    return-void

    :cond_0
    invoke-direct {p0, p1}, Lu9/h;-><init>(Landroidx/databinding/ViewDataBinding;)V

    iput-object p1, p0, Lu9/r;->k:Ld9/r0;

    return-void
.end method


# virtual methods
.method public final getTag()Ljava/lang/String;
    .locals 0

    iget p0, p0, Lu9/r;->j:I

    packed-switch p0, :pswitch_data_0

    const-string p0, "PredictionAppShortcutsCardItemViewHolder"

    return-object p0

    :pswitch_0
    const-string p0, "ListSmallCardItemViewHolder"

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final q()Landroidx/databinding/ViewDataBinding;
    .locals 1

    iget v0, p0, Lu9/r;->j:I

    iget-object p0, p0, Lu9/r;->k:Ld9/r0;

    packed-switch v0, :pswitch_data_0

    nop

    :pswitch_0
    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final r()Landroid/widget/ImageView;
    .locals 1

    iget v0, p0, Lu9/r;->j:I

    iget-object p0, p0, Lu9/r;->k:Ld9/r0;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget-object p0, p0, Ld9/r0;->e:Landroid/widget/ImageView;

    return-object p0

    :goto_0
    iget-object p0, p0, Ld9/r0;->e:Landroid/widget/ImageView;

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final v(Lu9/c;)V
    .locals 2

    iget-object v0, p0, Lu9/r;->k:Ld9/r0;

    iget p0, p0, Lu9/r;->j:I

    const-string v1, "cardItem"

    packed-switch p0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ld9/r0;->c(Lu9/c;)V

    return-void

    :goto_0
    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ld9/r0;->c(Lu9/c;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final w(Ljava/lang/String;)V
    .locals 1

    iget v0, p0, Lu9/r;->j:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget-object p0, p0, Lu9/r;->k:Ld9/r0;

    iget-object v0, p0, Ld9/r0;->i:Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;

    invoke-virtual {v0, p1}, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;->setContrastWord(Ljava/lang/String;)V

    iget-object p0, p0, Ld9/r0;->j:Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;

    invoke-virtual {p0, p1}, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContrastTextView;->setContrastWord(Ljava/lang/String;)V

    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
