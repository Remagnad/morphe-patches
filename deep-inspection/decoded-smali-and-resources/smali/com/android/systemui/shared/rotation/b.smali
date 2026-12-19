.class public final synthetic Lcom/android/systemui/shared/rotation/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnHoverListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, Lcom/android/systemui/shared/rotation/b;->e:I

    iput-object p2, p0, Lcom/android/systemui/shared/rotation/b;->h:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onHover(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 4

    iget v0, p0, Lcom/android/systemui/shared/rotation/b;->e:I

    const/16 v1, 0xa

    const-string v2, "this$0"

    const/4 v3, 0x0

    iget-object p0, p0, Lcom/android/systemui/shared/rotation/b;->h:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    check-cast p0, Lhc/i2;

    invoke-static {p0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/16 v2, 0x9

    if-eq v0, v2, :cond_1

    if-eq v0, v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    float-to-int v0, v0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p2

    float-to-int p2, p2

    iget-object p0, p0, Lhc/i2;->e:Lhc/m2;

    invoke-virtual {p0, v0, p2}, Lhc/m2;->b(II)Z

    move-result p0

    if-nez p0, :cond_2

    invoke-static {p1, v3}, Lhc/i2;->b(Landroid/view/View;Z)V

    goto :goto_0

    :cond_1
    const/4 p0, 0x1

    invoke-static {p1, p0}, Lhc/i2;->b(Landroid/view/View;Z)V

    :cond_2
    :goto_0
    return v3

    :pswitch_1
    check-cast p0, Lcom/android/systemui/shared/rotation/RotationButtonController;

    invoke-static {p0, p1, p2}, Lcom/android/systemui/shared/rotation/RotationButtonController;->b(Lcom/android/systemui/shared/rotation/RotationButtonController;Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p0

    return p0

    :goto_1
    check-cast p0, Lhc/m2;

    invoke-static {p0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    if-ne p1, v1, :cond_3

    const-string p1, "[AERO] [PWP] ACTION_HOVER_EXIT"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    float-to-int p1, p1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p2

    float-to-int p2, p2

    invoke-virtual {p0, p1, p2}, Lhc/m2;->b(II)Z

    move-result p1

    if-nez p1, :cond_3

    sget-object p1, Lcom/honeyspace/common/data/PanelState;->CLOSE:Lcom/honeyspace/common/data/PanelState;

    iget-object p0, p0, Lhc/m2;->j:Lcc/c;

    const/4 p2, 0x0

    invoke-virtual {p0, p2, p1}, Lcc/c;->b(Landroid/view/View;Lcom/honeyspace/common/data/PanelState;)Lkotlinx/coroutines/Job;

    :cond_3
    return v3

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
