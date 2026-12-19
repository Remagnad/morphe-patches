.class public final synthetic Lcom/honeyspace/transition/floating/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field public final synthetic e:F

.field public final synthetic h:F

.field public final synthetic i:F

.field public final synthetic j:F

.field public final synthetic k:F

.field public final synthetic l:F

.field public final synthetic m:F

.field public final synthetic n:F

.field public final synthetic o:F

.field public final synthetic p:F

.field public final synthetic q:Landroid/graphics/Path;

.field public final synthetic r:Lcom/honeyspace/transition/floating/IconShape$Squircle;


# direct methods
.method public synthetic constructor <init>(FFFFFFFFFFLandroid/graphics/Path;Lcom/honeyspace/transition/floating/IconShape$Squircle;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/honeyspace/transition/floating/c;->e:F

    iput p2, p0, Lcom/honeyspace/transition/floating/c;->h:F

    iput p3, p0, Lcom/honeyspace/transition/floating/c;->i:F

    iput p4, p0, Lcom/honeyspace/transition/floating/c;->j:F

    iput p5, p0, Lcom/honeyspace/transition/floating/c;->k:F

    iput p6, p0, Lcom/honeyspace/transition/floating/c;->l:F

    iput p7, p0, Lcom/honeyspace/transition/floating/c;->m:F

    iput p8, p0, Lcom/honeyspace/transition/floating/c;->n:F

    iput p9, p0, Lcom/honeyspace/transition/floating/c;->o:F

    iput p10, p0, Lcom/honeyspace/transition/floating/c;->p:F

    iput-object p11, p0, Lcom/honeyspace/transition/floating/c;->q:Landroid/graphics/Path;

    iput-object p12, p0, Lcom/honeyspace/transition/floating/c;->r:Lcom/honeyspace/transition/floating/IconShape$Squircle;

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 15

    move-object v0, p0

    iget v1, v0, Lcom/honeyspace/transition/floating/c;->e:F

    iget v2, v0, Lcom/honeyspace/transition/floating/c;->h:F

    iget v3, v0, Lcom/honeyspace/transition/floating/c;->i:F

    iget v4, v0, Lcom/honeyspace/transition/floating/c;->j:F

    iget v5, v0, Lcom/honeyspace/transition/floating/c;->k:F

    iget v6, v0, Lcom/honeyspace/transition/floating/c;->l:F

    iget v7, v0, Lcom/honeyspace/transition/floating/c;->m:F

    iget v8, v0, Lcom/honeyspace/transition/floating/c;->n:F

    const/4 v9, 0x0

    iget v10, v0, Lcom/honeyspace/transition/floating/c;->o:F

    const/4 v11, 0x0

    iget v12, v0, Lcom/honeyspace/transition/floating/c;->p:F

    iget-object v13, v0, Lcom/honeyspace/transition/floating/c;->q:Landroid/graphics/Path;

    iget-object v14, v0, Lcom/honeyspace/transition/floating/c;->r:Lcom/honeyspace/transition/floating/IconShape$Squircle;

    move v0, v1

    move v1, v2

    move v2, v3

    move v3, v4

    move v4, v5

    move v5, v6

    move v6, v7

    move v7, v8

    move v8, v9

    move v9, v10

    move v10, v11

    move v11, v12

    move-object v12, v13

    move-object v13, v14

    move-object/from16 v14, p1

    invoke-static/range {v0 .. v14}, Lcom/honeyspace/transition/floating/IconShape$Squircle;->b(FFFFFFFFFFFFLandroid/graphics/Path;Lcom/honeyspace/transition/floating/IconShape$Squircle;Landroid/animation/ValueAnimator;)V

    return-void
.end method
