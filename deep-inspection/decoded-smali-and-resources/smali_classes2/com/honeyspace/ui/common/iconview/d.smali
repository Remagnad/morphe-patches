.class public final synthetic Lcom/honeyspace/ui/common/iconview/d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field public final synthetic e:Lcom/honeyspace/ui/common/iconview/IconView;

.field public final synthetic h:Ljava/util/ArrayList;

.field public final synthetic i:I

.field public final synthetic j:F

.field public final synthetic k:Landroid/animation/ValueAnimator;

.field public final synthetic l:Landroid/graphics/Point;

.field public final synthetic m:F

.field public final synthetic n:F


# direct methods
.method public synthetic constructor <init>(Lcom/honeyspace/ui/common/iconview/IconView;Ljava/util/ArrayList;IFLandroid/animation/ValueAnimator;Landroid/graphics/Point;FF)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/iconview/d;->e:Lcom/honeyspace/ui/common/iconview/IconView;

    iput-object p2, p0, Lcom/honeyspace/ui/common/iconview/d;->h:Ljava/util/ArrayList;

    iput p3, p0, Lcom/honeyspace/ui/common/iconview/d;->i:I

    iput p4, p0, Lcom/honeyspace/ui/common/iconview/d;->j:F

    iput-object p5, p0, Lcom/honeyspace/ui/common/iconview/d;->k:Landroid/animation/ValueAnimator;

    iput-object p6, p0, Lcom/honeyspace/ui/common/iconview/d;->l:Landroid/graphics/Point;

    iput p7, p0, Lcom/honeyspace/ui/common/iconview/d;->m:F

    iput p8, p0, Lcom/honeyspace/ui/common/iconview/d;->n:F

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 9

    iget-object v0, p0, Lcom/honeyspace/ui/common/iconview/d;->e:Lcom/honeyspace/ui/common/iconview/IconView;

    iget-object v1, p0, Lcom/honeyspace/ui/common/iconview/d;->h:Ljava/util/ArrayList;

    iget v2, p0, Lcom/honeyspace/ui/common/iconview/d;->i:I

    iget v3, p0, Lcom/honeyspace/ui/common/iconview/d;->j:F

    iget-object v4, p0, Lcom/honeyspace/ui/common/iconview/d;->k:Landroid/animation/ValueAnimator;

    iget-object v5, p0, Lcom/honeyspace/ui/common/iconview/d;->l:Landroid/graphics/Point;

    iget v6, p0, Lcom/honeyspace/ui/common/iconview/d;->m:F

    iget v7, p0, Lcom/honeyspace/ui/common/iconview/d;->n:F

    move-object v8, p1

    invoke-static/range {v0 .. v8}, Lcom/honeyspace/ui/common/iconview/IconView;->e(Lcom/honeyspace/ui/common/iconview/IconView;Ljava/util/ArrayList;IFLandroid/animation/ValueAnimator;Landroid/graphics/Point;FFLandroid/animation/ValueAnimator;)V

    return-void
.end method
