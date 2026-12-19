.class Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController$PartialBlurBgHandler;
.super Landroid/os/Handler;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "PartialBlurBgHandler"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;


# direct methods
.method private constructor <init>(Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;)V
    .locals 0

    .line 2
    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController$PartialBlurBgHandler;->this$0:Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;I)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController$PartialBlurBgHandler;-><init>(Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 6

    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcl/d;

    if-nez p1, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lhk/x;->a()Lhk/x;

    move-result-object v0

    invoke-virtual {v0}, Lhk/x;->e()I

    move-result v0

    invoke-static {}, Lhk/x;->a()Lhk/x;

    move-result-object v1

    invoke-virtual {v1}, Lhk/x;->c()I

    move-result v1

    invoke-virtual {p1}, Lcl/d;->getChangablePanelWidth()I

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {p1}, Lcl/d;->getSecurityPanelView()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {p1}, Lcl/d;->getChangablePanelWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-static {}, Lhk/f;->b()Lhk/f;

    move-result-object v2

    iget v2, v2, Lhk/f;->c:F

    mul-float/2addr v0, v2

    float-to-int v0, v0

    invoke-static {}, Lk9/a;->Z()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-static {}, Lhk/x;->a()Lhk/x;

    move-result-object v1

    invoke-virtual {v1}, Lhk/x;->c()I

    move-result v1

    invoke-static {}, Lhk/x;->a()Lhk/x;

    move-result-object v2

    invoke-virtual {v2}, Lhk/x;->e()I

    move-result v2

    add-int/2addr v2, v1

    sub-int v1, v2, v0

    :cond_1
    invoke-virtual {p1}, Lcl/d;->getBlurBg()Landroid/view/View;

    move-result-object v2

    iget-object v3, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController$PartialBlurBgHandler;->this$0:Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;

    invoke-static {}, Lhk/x;->a()Lhk/x;

    move-result-object v4

    invoke-virtual {v4}, Lhk/x;->d()I

    move-result v4

    invoke-static {}, Lhk/x;->a()Lhk/x;

    move-result-object v5

    invoke-virtual {v5}, Lhk/x;->b()I

    move-result v5

    invoke-static {v3, v1, v4, v0, v5}, Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;->b(Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;IIII)Landroid/graphics/drawable/BitmapDrawable;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p1}, Lcl/d;->getBlurBg()Landroid/view/View;

    move-result-object p1

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController$PartialBlurBgHandler;->this$0:Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;->c(Lcom/samsung/app/honeyspace/edge/controller/blur/CapturedBlurController;)Lcom/samsung/android/graphics/SemGfxImageFilter;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/view/View;->semSetGfxImageFilter(Lcom/samsung/android/graphics/SemGfxImageFilter;)V

    return-void
.end method
