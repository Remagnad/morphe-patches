.class public final synthetic Lcom/honeyspace/ui/common/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/dynamicanimation/animation/i;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:F

.field public final synthetic c:F

.field public final synthetic d:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;FFI)V
    .locals 0

    iput p4, p0, Lcom/honeyspace/ui/common/b;->a:I

    iput-object p1, p0, Lcom/honeyspace/ui/common/b;->d:Ljava/lang/Object;

    iput p2, p0, Lcom/honeyspace/ui/common/b;->b:F

    iput p3, p0, Lcom/honeyspace/ui/common/b;->c:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Landroidx/dynamicanimation/animation/k;FF)V
    .locals 8

    iget v0, p0, Lcom/honeyspace/ui/common/b;->a:I

    iget-object v1, p0, Lcom/honeyspace/ui/common/b;->d:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    move-object v2, v1

    check-cast v2, Landroid/view/View;

    iget v3, p0, Lcom/honeyspace/ui/common/b;->b:F

    iget v4, p0, Lcom/honeyspace/ui/common/b;->c:F

    move-object v5, p1

    move v6, p2

    move v7, p3

    invoke-static/range {v2 .. v7}, Lcom/honeyspace/ui/common/CellLayout;->a(Landroid/view/View;FFLandroidx/dynamicanimation/animation/k;FF)V

    return-void

    :goto_0
    check-cast v1, Lqe/k;

    const-string p1, "this$0"

    invoke-static {v1, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, v1, Lqe/k;->x:Landroid/view/View;

    const/4 p2, 0x0

    const-string p3, "targetView"

    if-eqz p1, :cond_2

    invoke-virtual {v1}, Lqe/k;->a()Z

    move-result v0

    invoke-static {p1, v0}, Luh/a;->I(Landroid/view/View;Z)F

    move-result p1

    iget-object v0, v1, Lqe/k;->x:Landroid/view/View;

    if-eqz v0, :cond_1

    iget-object v2, v1, Lqe/k;->e:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v1, v2, v0, p1}, Lqe/k;->e(Landroidx/recyclerview/widget/RecyclerView;Landroid/view/View;F)V

    iget-object v0, v1, Lqe/k;->x:Landroid/view/View;

    if-eqz v0, :cond_0

    sget-object p2, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/RangeMapperUtils;

    iget p3, p0, Lcom/honeyspace/ui/common/b;->b:F

    sub-float p1, p3, p1

    div-float/2addr p1, p3

    const/high16 p3, 0x3f800000    # 1.0f

    iget p0, p0, Lcom/honeyspace/ui/common/b;->c:F

    invoke-virtual {p2, p1, p0, p3}, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->mapRange(FFF)F

    move-result p0

    invoke-virtual {v0, p0}, Landroid/view/View;->setAlpha(F)V

    return-void

    :cond_0
    invoke-static {p3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw p2

    :cond_1
    invoke-static {p3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw p2

    :cond_2
    invoke-static {p3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw p2

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
