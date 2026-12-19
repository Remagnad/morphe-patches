.class public final Loj/b;
.super Landroid/app/Dialog;
.source "SourceFile"


# static fields
.field public static final synthetic t:I


# instance fields
.field public final e:Landroid/content/Context;

.field public final h:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

.field public i:Landroid/widget/LinearLayout;

.field public j:Landroid/widget/LinearLayout;

.field public k:Landroid/widget/LinearLayout;

.field public l:Landroid/widget/LinearLayout;

.field public m:Landroid/widget/RadioButton;

.field public n:Landroid/widget/RadioButton;

.field public o:Landroid/widget/Switch;

.field public p:Landroid/widget/Switch;

.field public q:Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/TabStrip;

.field public r:Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/TabStrip;

.field public final s:Le2/a;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;)V
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Loj/b;->e:Landroid/content/Context;

    iput-object p2, p0, Loj/b;->h:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    new-instance p2, Landroid/widget/LinearLayout;

    invoke-direct {p2, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p2, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    const v0, 0x7f0d0020

    invoke-virtual {p1, v0, p2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    const p1, 0x7f0a0396

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Loj/b;->j:Landroid/widget/LinearLayout;

    const p1, 0x7f0a0617

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Loj/b;->k:Landroid/widget/LinearLayout;

    const p1, 0x7f0a05cf

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Loj/b;->l:Landroid/widget/LinearLayout;

    const p1, 0x7f0a0616

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/RadioButton;

    iput-object p1, p0, Loj/b;->m:Landroid/widget/RadioButton;

    const p1, 0x7f0a05ce

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/RadioButton;

    iput-object p1, p0, Loj/b;->n:Landroid/widget/RadioButton;

    const p1, 0x7f0a053e

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/TabStrip;

    iput-object p1, p0, Loj/b;->q:Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/TabStrip;

    const p1, 0x7f0a009c

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Switch;

    iput-object p1, p0, Loj/b;->o:Landroid/widget/Switch;

    const p1, 0x7f0a0505

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/TabStrip;

    iput-object p1, p0, Loj/b;->r:Lcom/samsung/app/honeyspace/edge/appsedge/common/ui/TabStrip;

    const p1, 0x7f0a009b

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Switch;

    iput-object p1, p0, Loj/b;->p:Landroid/widget/Switch;

    iput-object p2, p0, Loj/b;->i:Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p0, p1}, Loj/b;->b(Landroid/view/Window;)V

    new-instance p1, Le2/a;

    const/16 p2, 0x1c

    invoke-direct {p1, p2, p0}, Le2/a;-><init>(ILjava/lang/Object;)V

    iput-object p1, p0, Loj/b;->s:Le2/a;

    return-void
.end method


# virtual methods
.method public final a(Landroid/widget/Switch;Z)V
    .locals 4

    iget-object p0, p0, Loj/b;->e:Landroid/content/Context;

    if-eqz p2, :cond_0

    const p2, 0x7f1303ac

    invoke-virtual {p0, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    const p2, 0x7f1303ab

    invoke-virtual {p0, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    :goto_0
    sget-object p2, Ly0/y0;->a:Ljava/util/WeakHashMap;

    new-instance p2, Ly0/g0;

    const/16 v0, 0x1e

    const/4 v1, 0x2

    const v2, 0x7f0a05c8

    const/16 v3, 0x40

    invoke-direct {p2, v2, v3, v0, v1}, Ly0/g0;-><init>(IIII)V

    invoke-virtual {p2, p1, p0}, Ly0/i0;->c(Landroid/view/View;Ljava/lang/Object;)V

    return-void
.end method

.method public final b(Landroid/view/Window;)V
    .locals 10

    if-nez p1, :cond_0

    return-void

    :cond_0
    invoke-virtual {p1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iget-object v1, p0, Loj/b;->i:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_5

    const v2, 0x7f0a01a4

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const-string v3, "container.resources"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v3, Landroid/util/DisplayMetrics;

    invoke-direct {v3}, Landroid/util/DisplayMetrics;-><init>()V

    iget-object p0, p0, Loj/b;->e:Landroid/content/Context;

    const-string v4, "window"

    invoke-virtual {p0, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    const-string v5, "null cannot be cast to non-null type android.view.WindowManager"

    invoke-static {v4, v5}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, Landroid/view/WindowManager;

    invoke-interface {v4}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    sget-boolean v5, Lki/c;->a:Z

    invoke-static {}, Lki/b;->c()Z

    move-result v5

    const/4 v6, 0x1

    if-eqz v5, :cond_4

    const v5, 0x800033

    iput v5, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    const v5, 0x7f070998

    invoke-virtual {v2, v5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v5

    const v7, 0x7f070994

    invoke-virtual {v2, v7}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v8

    iget v9, v3, Landroid/util/DisplayMetrics;->widthPixels:I

    sub-int/2addr v9, v8

    if-le v5, v9, :cond_1

    goto :goto_0

    :cond_1
    move v9, v5

    :goto_0
    iput v9, v4, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const-string v9, "context.resources"

    invoke-static {p0, v9}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    const-string v9, "resources.configuration"

    invoke-static {p0, v9}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/content/res/Configuration;->getLayoutDirection()I

    move-result p0

    if-ne p0, v6, :cond_2

    goto :goto_1

    :cond_2
    const/4 v6, 0x0

    :goto_1
    if-eqz v6, :cond_3

    goto :goto_2

    :cond_3
    iget p0, v3, Landroid/util/DisplayMetrics;->widthPixels:I

    sub-int/2addr p0, v5

    sub-int v8, p0, v8

    :goto_2
    iput v8, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    invoke-virtual {v2, v7}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    iput p0, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    goto :goto_3

    :cond_4
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v2, 0x7f0902c1

    iget v3, v3, Landroid/util/DisplayMetrics;->widthPixels:I

    invoke-virtual {p0, v2, v3, v6}, Landroid/content/res/Resources;->getFraction(III)F

    move-result p0

    float-to-int p0, p0

    iput p0, v4, Landroid/view/ViewGroup$LayoutParams;->width:I

    :goto_3
    invoke-virtual {v1, v4}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p1, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    :cond_5
    return-void
.end method
