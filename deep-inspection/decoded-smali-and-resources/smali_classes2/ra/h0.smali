.class public final synthetic Lra/h0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/dynamicanimation/animation/i;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    iput p1, p0, Lra/h0;->a:I

    iput-object p2, p0, Lra/h0;->b:Ljava/lang/Object;

    iput-object p3, p0, Lra/h0;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Landroidx/dynamicanimation/animation/k;FF)V
    .locals 3

    iget p1, p0, Lra/h0;->a:I

    const-string p3, "this$0"

    iget-object v0, p0, Lra/h0;->c:Ljava/lang/Object;

    iget-object p0, p0, Lra/h0;->b:Ljava/lang/Object;

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p0, Lcom/honeyspace/ui/honeypots/appscreen/presentation/DragGuide;

    check-cast v0, Landroid/view/View;

    sget p1, Lcom/honeyspace/ui/honeypots/appscreen/presentation/DragGuide;->j:I

    invoke-static {p0, p3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "$dropView"

    invoke-static {v0, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object p0, Lcom/honeyspace/common/utils/ExtensionFloat;->INSTANCE:Lcom/honeyspace/common/utils/ExtensionFloat;

    const p1, 0x3e99999a    # 0.3f

    invoke-virtual {p0, p1}, Lcom/honeyspace/common/utils/ExtensionFloat;->comp(F)F

    move-result p1

    mul-float/2addr p1, p2

    invoke-virtual {p0, p1}, Lcom/honeyspace/common/utils/ExtensionFloat;->comp(F)F

    move-result p1

    invoke-virtual {v0, p1}, Landroid/view/View;->setScaleX(F)V

    invoke-virtual {v0, p1}, Landroid/view/View;->setScaleY(F)V

    const/high16 p1, 0x3f000000    # 0.5f

    invoke-virtual {p0, p1}, Lcom/honeyspace/common/utils/ExtensionFloat;->comp(F)F

    move-result p1

    mul-float/2addr p1, p2

    invoke-virtual {p0, p1}, Lcom/honeyspace/common/utils/ExtensionFloat;->comp(F)F

    move-result p0

    invoke-virtual {v0, p0}, Landroid/view/View;->setAlpha(F)V

    return-void

    :goto_0
    check-cast p0, Leb/w1;

    check-cast v0, Leb/v1;

    invoke-static {p0, p3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "$dropAnimInfo"

    invoke-static {v0, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p0, 0x2

    new-array p0, p0, [I

    iget-object p1, v0, Leb/v1;->b:Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {p1, p0}, Landroid/view/View;->getLocationOnScreen([I)V

    const/4 p1, 0x0

    aget p1, p0, p1

    int-to-float p1, p1

    iget p3, v0, Leb/v1;->e:F

    add-float/2addr p1, p3

    iget p3, v0, Leb/v1;->c:F

    sub-float/2addr p1, p3

    iget v1, v0, Leb/v1;->g:F

    sub-float/2addr p1, v1

    const/4 v2, 0x1

    aget p0, p0, v2

    int-to-float p0, p0

    iget v2, v0, Leb/v1;->f:F

    add-float/2addr p0, v2

    iget v2, v0, Leb/v1;->d:F

    sub-float/2addr p0, v2

    sub-float/2addr p0, v1

    mul-float/2addr p1, p2

    add-float/2addr p1, p3

    iget-object p3, v0, Leb/v1;->a:Landroid/view/View;

    invoke-virtual {p3, p1}, Landroid/view/View;->setX(F)V

    mul-float/2addr p0, p2

    add-float/2addr p0, v2

    invoke-virtual {p3, p0}, Landroid/view/View;->setY(F)V

    iget p0, v0, Leb/v1;->h:F

    const/high16 p1, 0x3f800000    # 1.0f

    sub-float p0, p1, p0

    mul-float/2addr p0, p2

    sub-float/2addr p1, p0

    invoke-virtual {p3, p1}, Landroid/view/View;->setScaleX(F)V

    invoke-virtual {p3, p1}, Landroid/view/View;->setScaleY(F)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
