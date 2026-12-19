.class public final synthetic Lra/f;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lra/g0;

.field public final synthetic i:Landroid/view/View;


# direct methods
.method public synthetic constructor <init>(Lra/g0;Landroid/view/View;I)V
    .locals 0

    iput p3, p0, Lra/f;->e:I

    iput-object p1, p0, Lra/f;->h:Lra/g0;

    iput-object p2, p0, Lra/f;->i:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    iget v0, p0, Lra/f;->e:I

    iget-object v1, p0, Lra/f;->i:Landroid/view/View;

    const-string v2, "$it"

    iget-object p0, p0, Lra/f;->h:Lra/g0;

    const-string v3, "this$0"

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p0, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Lra/g0;->c(Landroid/view/View;)V

    return-void

    :goto_0
    invoke-static {p0, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Lra/g0;->c(Landroid/view/View;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
