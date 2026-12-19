.class public final Lhc/q0;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:Lfc/m;

.field public final synthetic h:Lkotlin/jvm/internal/z;

.field public final synthetic i:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

.field public final synthetic j:I


# direct methods
.method public constructor <init>(Lfc/m;Lkotlin/jvm/internal/z;Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;I)V
    .locals 0

    iput-object p1, p0, Lhc/q0;->e:Lfc/m;

    iput-object p2, p0, Lhc/q0;->h:Lkotlin/jvm/internal/z;

    iput-object p3, p0, Lhc/q0;->i:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

    iput p4, p0, Lhc/q0;->j:I

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 25

    move-object/from16 v0, p0

    iget-object v1, v0, Lhc/q0;->h:Lkotlin/jvm/internal/z;

    iget-object v1, v1, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    check-cast v1, Lcom/honeyspace/sdk/source/entity/IconStyle;

    iget-object v2, v0, Lhc/q0;->e:Lfc/m;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v3, "<set-?>"

    invoke-static {v1, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v1, v2, Lfc/m;->i:Lcom/honeyspace/sdk/source/entity/IconStyle;

    iget-object v1, v0, Lhc/q0;->i:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

    iget-object v3, v1, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    const/4 v4, 0x0

    const-string v5, "viewModel"

    if-eqz v3, :cond_5

    invoke-virtual {v3, v2}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->e0(Lfc/m;)V

    invoke-static {v1}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object v3

    sget-object v6, Lfa/d;->E:Lfa/d;

    invoke-static {v3, v6}, Lcn/m;->z0(Lcn/j;Lum/c;)Lcn/g;

    move-result-object v3

    iget v0, v0, Lhc/q0;->j:I

    new-instance v7, Lcn/f;

    invoke-direct {v7, v3}, Lcn/f;-><init>(Lcn/g;)V

    :goto_0
    invoke-virtual {v7}, Lcn/f;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-virtual {v7}, Lcn/f;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/iconview/IconView;->getIconStyle()Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v6

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x7ffe

    const/16 v23, 0x0

    move-object/from16 v24, v7

    move v7, v0

    invoke-static/range {v6 .. v23}, Lcom/honeyspace/sdk/source/entity/IconStyle;->copy$default(Lcom/honeyspace/sdk/source/entity/IconStyle;IZIIIIFZFFFILandroid/graphics/Point;ZZILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v6

    invoke-virtual {v3, v6}, Lcom/honeyspace/ui/common/iconview/IconView;->setIconStyle(Lcom/honeyspace/sdk/source/entity/IconStyle;)V

    iget-object v6, v1, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    if-eqz v6, :cond_2

    invoke-virtual {v6}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->K()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v6

    invoke-interface {v6}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lfc/m;

    if-eqz v6, :cond_0

    iget-object v6, v6, Lfc/m;->i:Lcom/honeyspace/sdk/source/entity/IconStyle;

    goto :goto_1

    :cond_0
    move-object v6, v4

    :goto_1
    if-nez v6, :cond_1

    goto :goto_2

    :cond_1
    invoke-virtual {v3}, Lcom/honeyspace/ui/common/iconview/IconView;->iconSize()I

    move-result v7

    invoke-virtual {v6, v7}, Lcom/honeyspace/sdk/source/entity/IconStyle;->setIconSize(I)V

    :goto_2
    const/high16 v6, 0x3f800000    # 1.0f

    invoke-virtual {v3, v6}, Landroid/view/View;->setScaleX(F)V

    invoke-virtual {v3, v6}, Landroid/view/View;->setScaleY(F)V

    move-object/from16 v7, v24

    goto :goto_0

    :cond_2
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_3
    iget-object v0, v1, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->l:Lhc/h0;

    if-eqz v0, :cond_4

    iget-object v1, v2, Lfc/m;->i:Lcom/honeyspace/sdk/source/entity/IconStyle;

    invoke-virtual {v0, v1}, Lhc/h0;->q(Lcom/honeyspace/sdk/source/entity/IconStyle;)V

    sget-object v0, Lmm/n;->a:Lmm/n;

    return-object v0

    :cond_4
    const-string v0, "adapter"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_5
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4
.end method
