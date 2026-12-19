.class public final synthetic Lof/u;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/dynamicanimation/animation/i;


# instance fields
.field public final synthetic a:Lof/w;


# direct methods
.method public synthetic constructor <init>(Lof/w;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lof/u;->a:Lof/w;

    return-void
.end method


# virtual methods
.method public final a(Landroidx/dynamicanimation/animation/k;FF)V
    .locals 3

    iget-object p0, p0, Lof/u;->a:Lof/w;

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, Lof/w;->i:Landroid/graphics/PointF;

    iget p3, p1, Landroid/graphics/PointF;->x:F

    iget-object v0, p0, Lof/w;->j:Landroid/graphics/PointF;

    iget v1, v0, Landroid/graphics/PointF;->x:F

    mul-float/2addr v1, p2

    sub-float/2addr p3, v1

    iget-object v1, p0, Lof/w;->n:Lof/v;

    iput p3, v1, Lof/v;->a:F

    iget p1, p1, Landroid/graphics/PointF;->y:F

    iget p3, v0, Landroid/graphics/PointF;->y:F

    mul-float/2addr p3, p2

    sub-float/2addr p1, p3

    iput p1, v1, Lof/v;->b:F

    const p1, 0x3dcccccd    # 0.1f

    mul-float/2addr p1, p2

    const/high16 p3, 0x3f800000    # 1.0f

    sub-float v0, p3, p2

    mul-float v2, v0, p3

    add-float/2addr v2, p1

    iput v2, v1, Lof/v;->e:F

    cmpl-float p1, v2, p3

    if-lez p1, :cond_0

    iput p3, v1, Lof/v;->e:F

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    cmpg-float p3, v2, p1

    if-gez p3, :cond_1

    iput p1, v1, Lof/v;->e:F

    :cond_1
    :goto_0
    iget-object p0, p0, Lof/w;->k:Landroid/graphics/PointF;

    iget p1, p0, Landroid/graphics/PointF;->x:F

    mul-float/2addr p1, p2

    add-float/2addr p1, v0

    iput p1, v1, Lof/v;->c:F

    iget p0, p0, Landroid/graphics/PointF;->y:F

    mul-float/2addr p0, p2

    add-float/2addr p0, v0

    iput p0, v1, Lof/v;->d:F

    return-void
.end method
