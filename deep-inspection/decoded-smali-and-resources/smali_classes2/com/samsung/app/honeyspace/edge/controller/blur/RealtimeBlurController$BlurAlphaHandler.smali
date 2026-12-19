.class Lcom/samsung/app/honeyspace/edge/controller/blur/RealtimeBlurController$BlurAlphaHandler;
.super Lgk/a;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/app/honeyspace/edge/controller/blur/RealtimeBlurController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "BlurAlphaHandler"
.end annotation


# direct methods
.method public constructor <init>(Landroid/os/Looper;)V
    .locals 0

    invoke-direct {p0, p1}, Lgk/a;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessageWithTrace(Landroid/os/Message;)V
    .locals 3

    iget-object p0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p0, Lcl/d;

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lcl/d;->getRealTimeBlurEnabled()Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    new-instance v0, Ly3/d;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ly3/d;-><init>(I)V

    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string v1, "blur_alpha_key"

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2}, Landroid/os/Bundle;->getFloat(Ljava/lang/String;F)F

    move-result p1

    const/high16 v1, 0x42fa0000    # 125.0f

    mul-float/2addr p1, v1

    float-to-int p1, p1

    invoke-virtual {v0, p1}, Ly3/d;->c(I)V

    invoke-virtual {p0}, Lcl/d;->getCornerRadius()F

    move-result p1

    invoke-virtual {v0, p1}, Ly3/d;->a(F)V

    invoke-virtual {p0}, Lcl/d;->getBlurBg()Landroid/view/View;

    move-result-object p0

    invoke-static {p0, v0}, Lhi/a;->T0(Landroid/view/View;Ly3/d;)V

    return-void
.end method
