.class public final Lha/u;
.super Lha/i;
.source "SourceFile"


# instance fields
.field public final b0:I

.field public final c0:I

.field public final d0:I

.field public final e0:I

.field public final f0:I

.field public final g0:I


# direct methods
.method public constructor <init>(Landroid/content/Context;IILcom/honeyspace/common/ui/window/WindowBounds;Landroidx/appcompat/widget/j4;Landroid/graphics/Point;)V
    .locals 3

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "windowBounds"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "cellLayoutStyleInfo"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct/range {p0 .. p6}, Lha/i;-><init>(Landroid/content/Context;IILcom/honeyspace/common/ui/window/WindowBounds;Landroidx/appcompat/widget/j4;Landroid/graphics/Point;)V

    const/4 p4, 0x5

    invoke-static {p1, p4}, Li4/e;->n(Landroid/content/Context;I)Lmm/j;

    move-result-object p1

    invoke-virtual {p1}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    sget-object v0, Lcom/honeyspace/sdk/GlobalSettingKeys;->INSTANCE:Lcom/honeyspace/sdk/GlobalSettingKeys;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getNAVIGATION_BAR_GESTURE_WHILE_HIDDEN()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v1

    invoke-interface {p4, v1}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p4

    invoke-interface {p4}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Ljava/lang/Integer;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez p4, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p4}, Ljava/lang/Integer;->intValue()I

    move-result p4

    if-ne p4, v2, :cond_1

    move p4, v2

    goto :goto_1

    :cond_1
    :goto_0
    move p4, v1

    :goto_1
    invoke-virtual {p1}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getNAVIGATION_BAR_GESTURE_HINT()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p1

    invoke-interface {p1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    if-nez p1, :cond_2

    goto :goto_2

    :cond_2
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-nez p1, :cond_3

    goto :goto_3

    :cond_3
    :goto_2
    move v2, v1

    :goto_3
    const p1, 0x7f090193

    invoke-virtual {p0, p1, p2}, Lha/n;->J(II)I

    move-result p1

    iput p1, p0, Lha/u;->b0:I

    iput p1, p0, Lha/u;->c0:I

    const p1, 0x7f090191

    invoke-virtual {p0, p1, p3}, Lha/n;->J(II)I

    move-result p1

    iput p1, p0, Lha/u;->d0:I

    const p1, 0x7f09018b

    invoke-virtual {p0, p1, p3}, Lha/n;->J(II)I

    move-result p1

    iput p1, p0, Lha/u;->e0:I

    if-eqz p4, :cond_6

    if-le p2, p3, :cond_4

    invoke-virtual {p5, p6}, Landroidx/appcompat/widget/j4;->c(Landroid/graphics/Point;)Lha/b;

    int-to-float p1, p3

    const/4 p2, 0x0

    goto :goto_4

    :cond_4
    if-eqz v2, :cond_5

    int-to-float p2, p3

    const p1, 0x3d3851ec    # 0.045f

    :goto_4
    mul-float/2addr p2, p1

    float-to-int v1, p2

    goto :goto_5

    :cond_5
    invoke-virtual {p5, p6}, Landroidx/appcompat/widget/j4;->c(Landroid/graphics/Point;)Lha/b;

    move-result-object p1

    int-to-float p2, p3

    iget p1, p1, Lha/b;->b:F

    mul-float/2addr p1, p2

    float-to-int v1, p1

    :cond_6
    :goto_5
    iput v1, p0, Lha/u;->f0:I

    const p1, 0x7f0901a4

    invoke-virtual {p0, p1, p3}, Lha/n;->J(II)I

    move-result p1

    iput p1, p0, Lha/u;->g0:I

    return-void
.end method


# virtual methods
.method public final K()I
    .locals 0

    iget p0, p0, Lha/u;->g0:I

    return p0
.end method

.method public final a()F
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public final b()I
    .locals 0

    iget p0, p0, Lha/u;->f0:I

    return p0
.end method

.method public final d()I
    .locals 0

    iget p0, p0, Lha/u;->e0:I

    return p0
.end method

.method public final h()I
    .locals 0

    iget p0, p0, Lha/u;->d0:I

    return p0
.end method

.method public final i()I
    .locals 0

    iget p0, p0, Lha/u;->b0:I

    return p0
.end method

.method public final j()I
    .locals 0

    iget p0, p0, Lha/u;->c0:I

    return p0
.end method
