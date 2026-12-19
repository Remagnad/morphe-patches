.class public Lcom/samsung/app/honeyspace/edge/controller/blur/RealtimeBlurController;
.super Lcom/samsung/app/honeyspace/edge/controller/blur/BlurController;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/app/honeyspace/edge/controller/blur/RealtimeBlurController$BlurAlphaHandler;
    }
.end annotation


# static fields
.field private static final BLUR_ALPHA_DELAY_MS:I = 0xa

.field private static final BLUR_ALPHA_KEY:Ljava/lang/String; = "blur_alpha_key"

.field public static final TAG:Ljava/lang/String; = "Edge.RealtimeBlurController"


# instance fields
.field private final mBlurAlphaHandler:Landroid/os/Handler;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/blur/BlurController;-><init>(Landroid/content/Context;)V

    new-instance p1, Lcom/samsung/app/honeyspace/edge/controller/blur/RealtimeBlurController$BlurAlphaHandler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/samsung/app/honeyspace/edge/controller/blur/RealtimeBlurController$BlurAlphaHandler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/RealtimeBlurController;->mBlurAlphaHandler:Landroid/os/Handler;

    return-void
.end method


# virtual methods
.method public getDimAmount()F
    .locals 0

    const p0, 0x3f19999a    # 0.6f

    return p0
.end method

.method public getDimColor(Landroid/content/Context;)I
    .locals 1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const p1, 0x7f06007b

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result p0

    return p0
.end method

.method public bridge synthetic getProgressDim(F)I
    .locals 0

    invoke-super {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/blur/BlurController;->getProgressDim(F)I

    move-result p0

    return p0
.end method

.method public initPartialBlurView(Lcl/d;)V
    .locals 0

    return-void
.end method

.method public onConfigurationChanged()V
    .locals 0

    return-void
.end method

.method public bridge synthetic onNightModeChanged()V
    .locals 0

    invoke-super {p0}, Lcom/samsung/app/honeyspace/edge/controller/blur/BlurController;->onNightModeChanged()V

    return-void
.end method

.method public removeFullBlurBg(Landroid/view/View;)V
    .locals 0

    const/16 p0, 0x8

    invoke-virtual {p1, p0}, Landroid/view/View;->setVisibility(I)V

    const/4 p0, 0x0

    invoke-static {p1, p0}, Lhi/a;->T0(Landroid/view/View;Ly3/d;)V

    return-void
.end method

.method public setFullBlurAlpha(Landroid/view/View;Landroid/view/View;F)V
    .locals 1

    invoke-virtual {p1, p3}, Landroid/view/View;->setAlpha(F)V

    new-instance p2, Ly3/d;

    const/4 v0, 0x0

    invoke-direct {p2, v0}, Ly3/d;-><init>(I)V

    const/high16 v0, 0x43960000    # 300.0f

    mul-float/2addr v0, p3

    float-to-int v0, v0

    invoke-virtual {p2, v0}, Ly3/d;->c(I)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/BlurController;->mContext:Landroid/content/Context;

    invoke-static {p0}, Lhk/y;->l(Landroid/content/Context;)Z

    move-result p0

    invoke-virtual {p2, p3, p0}, Ly3/d;->b(FZ)V

    invoke-static {p1, p2}, Lhi/a;->T0(Landroid/view/View;Ly3/d;)V

    return-void
.end method

.method public setFullBlurBg(Landroid/view/View;)V
    .locals 0

    const/4 p0, 0x0

    invoke-virtual {p1, p0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public setPartialBlurAlpha(Lcl/d;F)V
    .locals 2

    invoke-virtual {p1}, Lcl/d;->getBlurBg()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/RealtimeBlurController;->mBlurAlphaHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v1

    if-eqz v1, :cond_0

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v1, p2, v1

    if-eqz v1, :cond_0

    return-void

    :cond_0
    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/RealtimeBlurController;->mBlurAlphaHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    const-string v1, "blur_alpha_key"

    invoke-virtual {p1, v1, p2}, Landroid/os/Bundle;->putFloat(Ljava/lang/String;F)V

    invoke-virtual {v0, p1}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/RealtimeBlurController;->mBlurAlphaHandler:Landroid/os/Handler;

    const-wide/16 p1, 0xa

    invoke-virtual {p0, v0, p1, p2}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    return-void
.end method

.method public setPartialBlurBg(Lcl/d;Z)V
    .locals 1

    invoke-virtual {p1}, Lcl/d;->getRealTimeBlurEnabled()Z

    move-result p0

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    if-nez p2, :cond_0

    invoke-virtual {p1, v0}, Lcl/d;->setRealTimeBlurEnabled(Z)V

    invoke-virtual {p1}, Lcl/d;->getBlurBg()Landroid/view/View;

    move-result-object p0

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lhi/a;->T0(Landroid/view/View;Ly3/d;)V

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lcl/d;->getRealTimeBlurEnabled()Z

    move-result p0

    if-nez p0, :cond_2

    if-eqz p2, :cond_2

    const/4 p0, 0x1

    invoke-virtual {p1, p0}, Lcl/d;->setRealTimeBlurEnabled(Z)V

    sget-boolean p2, Lhk/j;->d:Z

    if-nez p2, :cond_1

    const-string p0, "Edge.RealtimeBlurController"

    const-string p1, "setPartialBlurBg : not full window"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_1
    new-instance p2, Ly3/d;

    invoke-direct {p2, v0}, Ly3/d;-><init>(I)V

    invoke-virtual {p2, p0}, Ly3/d;->c(I)V

    invoke-virtual {p1}, Lcl/d;->getCornerRadius()F

    move-result p0

    invoke-virtual {p2, p0}, Ly3/d;->a(F)V

    invoke-virtual {p1}, Lcl/d;->getBlurBg()Landroid/view/View;

    move-result-object p0

    invoke-static {p0, p2}, Lhi/a;->T0(Landroid/view/View;Ly3/d;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public updateBlurBackground(Landroid/view/View;Landroid/view/View;Z)V
    .locals 0

    invoke-virtual {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/blur/RealtimeBlurController;->removeFullBlurBg(Landroid/view/View;)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/blur/BlurController;->mContext:Landroid/content/Context;

    invoke-static {p0}, Lwk/a;->e(Landroid/content/Context;)Lwk/i;

    move-result-object p0

    invoke-virtual {p0, p3}, Lwk/i;->u(Z)V

    return-void
.end method
