.class public final synthetic Lcom/honeyspace/ui/common/iconview/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:I

.field public final synthetic i:Landroid/animation/ValueAnimator;

.field public final synthetic j:Landroid/graphics/Point;

.field public final synthetic k:Lcom/honeyspace/ui/common/iconview/FolderIconView;


# direct methods
.method public synthetic constructor <init>(IILandroid/animation/ValueAnimator;Landroid/graphics/Point;Lcom/honeyspace/ui/common/iconview/FolderIconView;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/honeyspace/ui/common/iconview/a;->e:I

    iput p2, p0, Lcom/honeyspace/ui/common/iconview/a;->h:I

    iput-object p3, p0, Lcom/honeyspace/ui/common/iconview/a;->i:Landroid/animation/ValueAnimator;

    iput-object p4, p0, Lcom/honeyspace/ui/common/iconview/a;->j:Landroid/graphics/Point;

    iput-object p5, p0, Lcom/honeyspace/ui/common/iconview/a;->k:Lcom/honeyspace/ui/common/iconview/FolderIconView;

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 6

    iget v0, p0, Lcom/honeyspace/ui/common/iconview/a;->e:I

    iget v1, p0, Lcom/honeyspace/ui/common/iconview/a;->h:I

    iget-object v2, p0, Lcom/honeyspace/ui/common/iconview/a;->i:Landroid/animation/ValueAnimator;

    iget-object v3, p0, Lcom/honeyspace/ui/common/iconview/a;->j:Landroid/graphics/Point;

    iget-object v4, p0, Lcom/honeyspace/ui/common/iconview/a;->k:Lcom/honeyspace/ui/common/iconview/FolderIconView;

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lcom/honeyspace/ui/common/iconview/FolderIconView;->i(IILandroid/animation/ValueAnimator;Landroid/graphics/Point;Lcom/honeyspace/ui/common/iconview/FolderIconView;Landroid/animation/ValueAnimator;)V

    return-void
.end method
