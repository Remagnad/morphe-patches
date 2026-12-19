.class public final Lra/j;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lra/g0;


# direct methods
.method public synthetic constructor <init>(Lra/g0;I)V
    .locals 0

    iput p2, p0, Lra/j;->e:I

    iput-object p1, p0, Lra/j;->h:Lra/g0;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final bridge synthetic invoke()Ljava/lang/Object;
    .locals 2

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, Lra/j;->e:I

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    .line 6
    :pswitch_0
    invoke-virtual {p0}, Lra/j;->invoke()V

    return-object v0

    .line 7
    :pswitch_1
    invoke-virtual {p0}, Lra/j;->invoke()V

    return-object v0

    .line 8
    :goto_0
    invoke-virtual {p0}, Lra/j;->invoke()V

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke()V
    .locals 1

    iget v0, p0, Lra/j;->e:I

    iget-object p0, p0, Lra/j;->h:Lra/g0;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 1
    :pswitch_0
    invoke-virtual {p0}, Lra/g0;->q()V

    return-void

    .line 2
    :pswitch_1
    iget-object v0, p0, Lra/g0;->w:Lra/p0;

    if-eqz v0, :cond_0

    .line 3
    invoke-virtual {p0}, Lra/g0;->g()Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/AppscreenViewModel;

    move-result-object p0

    const/4 v0, 0x0

    .line 4
    iput-boolean v0, p0, Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/AppscreenViewModel;->D:Z

    :cond_0
    return-void

    .line 5
    :goto_0
    invoke-virtual {p0}, Lra/g0;->q()V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
