.class public final Ls9/z;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:I

.field public final synthetic i:Lcom/honeyspace/common/log/LogTag;

.field public final synthetic j:Ljava/lang/Object;


# direct methods
.method public constructor <init>(ILc9/i0;Ls9/i0;)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Ls9/z;->e:I

    .line 1
    iput p1, p0, Ls9/z;->h:I

    iput-object p3, p0, Ls9/z;->i:Lcom/honeyspace/common/log/LogTag;

    iput-object p2, p0, Ls9/z;->j:Ljava/lang/Object;

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method

.method public constructor <init>(Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;ILic/o;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Ls9/z;->e:I

    .line 2
    iput-object p1, p0, Ls9/z;->i:Lcom/honeyspace/common/log/LogTag;

    iput p2, p0, Ls9/z;->h:I

    iput-object p3, p0, Ls9/z;->j:Ljava/lang/Object;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final bridge synthetic invoke()Ljava/lang/Object;
    .locals 2

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, Ls9/z;->e:I

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    .line 1
    :pswitch_0
    invoke-virtual {p0}, Ls9/z;->invoke()V

    return-object v0

    .line 2
    :goto_0
    invoke-virtual {p0}, Ls9/z;->invoke()V

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke()V
    .locals 4

    iget v0, p0, Ls9/z;->e:I

    iget-object v1, p0, Ls9/z;->j:Ljava/lang/Object;

    iget-object v2, p0, Ls9/z;->i:Lcom/honeyspace/common/log/LogTag;

    iget p0, p0, Ls9/z;->h:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 3
    :pswitch_0
    sget-object v0, Li9/c;->e:Li9/c;

    .line 4
    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    const-string v3, "202"

    .line 5
    invoke-virtual {v0, v3, p0}, Li9/c;->f(Ljava/lang/String;Ljava/lang/String;)V

    .line 6
    check-cast v2, Ls9/i0;

    .line 7
    iget-object p0, v2, Ls9/i0;->i:Ls9/e;

    .line 8
    check-cast v1, Lc9/i0;

    invoke-virtual {v1}, Lc9/i0;->d()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ls9/e;->f(Ljava/lang/String;)V

    return-void

    .line 9
    :goto_0
    check-cast v2, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

    const-string v0, "dropToCreateFolder doOnEnd"

    invoke-static {v2, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 10
    invoke-virtual {v2, p0}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n(I)Lcom/honeyspace/ui/common/iconview/FolderIconView;

    move-result-object v0

    if-eqz v0, :cond_2

    check-cast v1, Lic/o;

    .line 11
    invoke-static {}, Landroid/animation/ValueAnimator;->areAnimatorsEnabled()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 12
    iget-object v0, v1, Lic/o;->h:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

    .line 13
    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    if-eqz v0, :cond_0

    .line 14
    invoke-virtual {v0, p0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->G(I)Lfc/i;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 15
    new-instance v1, Lmm/f;

    const-wide/16 v2, 0x0

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-direct {v1, p0, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    iput-object v1, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->d0:Lmm/f;

    goto :goto_1

    :cond_0
    const-string p0, "viewModel"

    .line 16
    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    .line 17
    :cond_1
    new-instance p0, Lka/s;

    const/4 v1, 0x2

    invoke-direct {p0, v0, v1}, Lka/s;-><init>(Lcom/honeyspace/ui/common/iconview/FolderIconView;I)V

    const-wide/16 v1, 0x64

    invoke-virtual {v0, p0, v1, v2}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_2
    :goto_1
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
