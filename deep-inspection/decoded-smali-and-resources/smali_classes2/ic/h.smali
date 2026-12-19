.class public final Lic/h;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SourceFile"


# instance fields
.field public final synthetic e:I

.field public final synthetic h:I

.field public final synthetic i:Ljava/util/List;

.field public final synthetic j:Lcom/honeyspace/ui/common/iconview/IconView;

.field public final synthetic k:Lcom/honeyspace/common/log/LogTag;


# direct methods
.method public synthetic constructor <init>(Lcom/honeyspace/common/log/LogTag;ILjava/util/List;Lcom/honeyspace/ui/common/iconview/IconView;I)V
    .locals 0

    iput p5, p0, Lic/h;->e:I

    iput-object p1, p0, Lic/h;->k:Lcom/honeyspace/common/log/LogTag;

    iput p2, p0, Lic/h;->h:I

    iput-object p3, p0, Lic/h;->i:Ljava/util/List;

    iput-object p4, p0, Lic/h;->j:Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAnimationEnd(Landroid/animation/Animator;Z)V
    .locals 5

    iget p2, p0, Lic/h;->e:I

    iget v0, p0, Lic/h;->h:I

    iget-object v1, p0, Lic/h;->i:Ljava/util/List;

    iget-object v2, p0, Lic/h;->j:Lcom/honeyspace/ui/common/iconview/IconView;

    const-string v3, "dropToExistFolder onAnimationEnd"

    iget-object p0, p0, Lic/h;->k:Lcom/honeyspace/common/log/LogTag;

    const-string v4, "animation"

    packed-switch p2, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p1, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lic/o;

    invoke-static {p0, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p1, p0, Lic/o;->h:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

    new-instance p2, Lp8/t;

    const/16 v3, 0xb

    invoke-direct {p2, p0, v1, v3, v2}, Lp8/t;-><init>(Ljava/lang/Object;Ljava/lang/Object;ILjava/lang/Object;)V

    iget-object p0, p1, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    if-eqz p0, :cond_1

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->G(I)Lfc/i;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->A0:Ljc/a;

    invoke-interface {p0, p1, p2}, Ljc/a;->l(Lfc/i;Lum/a;)V

    :cond_0
    return-void

    :cond_1
    const-string p0, "viewModel"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :goto_0
    invoke-static {p1, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

    invoke-static {p0, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->h(Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;)Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object p1

    new-instance p2, Lp8/t;

    const/16 v3, 0xc

    invoke-direct {p2, p0, v1, v3, v2}, Lp8/t;-><init>(Ljava/lang/Object;Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {p1, v0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->h0(I)Llf/i0;

    move-result-object p0

    if-eqz p0, :cond_2

    iget-object p1, p1, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->T1:Lpf/n;

    invoke-interface {p1, p0, p2}, Lpf/n;->l(Llf/i0;Lum/a;)V

    :cond_2
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
