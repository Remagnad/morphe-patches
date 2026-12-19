.class public final Lta/l;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Lcom/honeyspace/common/utils/SupportedGridStyle;

.field public final c:Lcom/honeyspace/sdk/source/DeviceStatusSource;

.field public final d:Z

.field public final e:Lcom/honeyspace/ui/common/util/TaskbarUtil;

.field public final f:Lmm/j;

.field public final g:Lta/k;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/common/utils/CoverSyncHelper;ILcom/honeyspace/common/utils/SupportedGridStyle;Lcom/honeyspace/sdk/source/DeviceStatusSource;ZLcom/honeyspace/ui/common/util/TaskbarUtil;)V
    .locals 7

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "coverSyncHelper"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "deviceType"

    invoke-static {p3, v0}, Lcom/honeyspace/ui/common/parser/a;->u(ILjava/lang/String;)V

    const-string v0, "supportedGridStyle"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "deviceStatusSource"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "taskbarUtil"

    invoke-static {p7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lta/l;->a:Landroid/content/Context;

    iput-object p4, p0, Lta/l;->b:Lcom/honeyspace/common/utils/SupportedGridStyle;

    iput-object p5, p0, Lta/l;->c:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    iput-boolean p6, p0, Lta/l;->d:Z

    iput-object p7, p0, Lta/l;->e:Lcom/honeyspace/ui/common/util/TaskbarUtil;

    new-instance p6, Lr9/b;

    const/16 p7, 0xa

    invoke-direct {p6, p7, p0}, Lr9/b;-><init>(ILjava/lang/Object;)V

    invoke-static {p6}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p6

    iput-object p6, p0, Lta/l;->f:Lmm/j;

    invoke-virtual {p0}, Lta/l;->a()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p6

    invoke-virtual {p6}, Lcom/honeyspace/common/ui/window/WindowBounds;->getBaseScreenSize()Landroid/graphics/Point;

    move-result-object p6

    iget v3, p6, Landroid/graphics/Point;->y:I

    invoke-virtual {p0}, Lta/l;->a()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p6

    invoke-virtual {p6}, Lcom/honeyspace/common/ui/window/WindowBounds;->getBaseScreenSize()Landroid/graphics/Point;

    move-result-object p6

    iget v2, p6, Landroid/graphics/Point;->x:I

    const-string p6, "window"

    invoke-virtual {p1, p6}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p6

    const-string p7, "null cannot be cast to non-null type android.view.WindowManager"

    invoke-static {p6, p7}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p6, Landroid/view/WindowManager;

    invoke-interface {p6}, Landroid/view/WindowManager;->getCurrentWindowMetrics()Landroid/view/WindowMetrics;

    move-result-object p6

    invoke-virtual {p6}, Landroid/view/WindowMetrics;->getWindowInsets()Landroid/view/WindowInsets;

    move-result-object p6

    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result p7

    invoke-virtual {p6, p7}, Landroid/view/WindowInsets;->getInsetsIgnoringVisibility(I)Landroid/graphics/Insets;

    move-result-object p6

    const-string p7, "context.getSystemService\u2026pe.systemBars()\n        )"

    invoke-static {p6, p7}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p6, 0x0

    if-eqz p3, :cond_6

    add-int/lit8 p3, p3, -0x1

    if-eqz p3, :cond_5

    const/4 p7, 0x1

    if-eq p3, p7, :cond_4

    const/4 v0, 0x2

    if-eq p3, v0, :cond_1

    const/4 p2, 0x3

    if-ne p3, p2, :cond_0

    goto :goto_0

    :cond_0
    new-instance p0, Landroidx/fragment/app/y;

    invoke-direct {p0}, Landroidx/fragment/app/y;-><init>()V

    throw p0

    :cond_1
    const/4 p3, 0x0

    invoke-static {p5, p3, p7, p6}, Lcom/honeyspace/sdk/source/DeviceStatusSource$DefaultImpls;->isCoverState$default(Lcom/honeyspace/sdk/source/DeviceStatusSource;ZILjava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_2

    new-instance p2, Lta/i;

    invoke-virtual {p0}, Lta/l;->a()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v4

    move-object v0, p2

    move-object v1, p1

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lta/i;-><init>(Landroid/content/Context;IILcom/honeyspace/common/ui/window/WindowBounds;Lcom/honeyspace/common/utils/SupportedGridStyle;)V

    goto :goto_1

    :cond_2
    invoke-virtual {p2}, Lcom/honeyspace/common/utils/CoverSyncHelper;->isCoverSyncedDisplay()Z

    move-result p2

    if-eqz p2, :cond_3

    new-instance p2, Lta/h;

    invoke-virtual {p0}, Lta/l;->a()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v4

    move-object v0, p2

    move-object v1, p1

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lta/h;-><init>(Landroid/content/Context;IILcom/honeyspace/common/ui/window/WindowBounds;Lcom/honeyspace/common/utils/SupportedGridStyle;)V

    goto :goto_1

    :cond_3
    new-instance p2, Lta/j;

    invoke-virtual {p0}, Lta/l;->a()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v4

    const/4 v6, 0x0

    move-object v0, p2

    move-object v1, p1

    move-object v5, p4

    invoke-direct/range {v0 .. v6}, Lta/j;-><init>(Landroid/content/Context;IILcom/honeyspace/common/ui/window/WindowBounds;Lcom/honeyspace/common/utils/SupportedGridStyle;I)V

    goto :goto_1

    :cond_4
    new-instance p2, Lta/m;

    invoke-virtual {p0}, Lta/l;->a()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v4

    move-object v0, p2

    move-object v1, p1

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lta/m;-><init>(Landroid/content/Context;IILcom/honeyspace/common/ui/window/WindowBounds;Lcom/honeyspace/common/utils/SupportedGridStyle;)V

    goto :goto_1

    :cond_5
    :goto_0
    new-instance p2, Lta/j;

    invoke-virtual {p0}, Lta/l;->a()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v4

    const/4 v6, 0x1

    move-object v0, p2

    move-object v1, p1

    move-object v5, p4

    invoke-direct/range {v0 .. v6}, Lta/j;-><init>(Landroid/content/Context;IILcom/honeyspace/common/ui/window/WindowBounds;Lcom/honeyspace/common/utils/SupportedGridStyle;I)V

    :goto_1
    iput-object p2, p0, Lta/l;->g:Lta/k;

    return-void

    :cond_6
    throw p6
.end method


# virtual methods
.method public final a()Lcom/honeyspace/common/ui/window/WindowBounds;
    .locals 0

    iget-object p0, p0, Lta/l;->f:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/ui/window/WindowBounds;

    return-object p0
.end method
