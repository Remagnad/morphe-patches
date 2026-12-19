.class public final Lxb/j;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/c;


# instance fields
.field public final synthetic e:Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;

.field public final synthetic h:Lxb/m0;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;Lxb/m0;)V
    .locals 0

    iput-object p1, p0, Lxb/j;->e:Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;

    iput-object p2, p0, Lxb/j;->h:Lxb/m0;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    check-cast p1, Ljava/lang/Float;

    sget-object v0, Lcom/honeyspace/common/utils/SemBlurInfoWrapper;->INSTANCE:Lcom/honeyspace/common/utils/SemBlurInfoWrapper;

    iget-object v1, p0, Lxb/j;->e:Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;

    invoke-virtual {v1}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v1

    const-string v2, "root"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v2, 0x0

    iget-object p0, p0, Lxb/j;->h:Lxb/m0;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f0b0058

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v3

    int-to-float v3, v3

    const-string v4, "it"

    invoke-static {p1, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    mul-float/2addr p1, v3

    float-to-int p1, p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    sget-object p1, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result p1

    if-eqz p1, :cond_0

    const p1, 0x7f0704d5

    goto :goto_0

    :cond_0
    const p1, 0x7f0704d4

    :goto_0
    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    int-to-float p0, p0

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v7

    const/16 v8, 0x38

    const/4 v9, 0x0

    invoke-static/range {v0 .. v9}, Lcom/honeyspace/common/utils/SemBlurInfoWrapper;->setSemBlurInfo$default(Lcom/honeyspace/common/utils/SemBlurInfoWrapper;Landroid/view/View;ILjava/lang/Integer;Ljava/lang/Integer;Ljava/util/List;Landroid/graphics/Bitmap;Ljava/lang/Float;ILjava/lang/Object;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
