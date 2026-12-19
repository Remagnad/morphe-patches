.class public final synthetic Lcom/honeyspace/ui/common/iconview/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field public final synthetic e:Ljava/util/ArrayList;

.field public final synthetic h:Landroid/animation/ValueAnimator;

.field public final synthetic i:Lcom/honeyspace/ui/common/iconview/FolderIconView;

.field public final synthetic j:F

.field public final synthetic k:F


# direct methods
.method public synthetic constructor <init>(Ljava/util/ArrayList;Landroid/animation/ValueAnimator;Lcom/honeyspace/ui/common/iconview/FolderIconView;FF)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/iconview/b;->e:Ljava/util/ArrayList;

    iput-object p2, p0, Lcom/honeyspace/ui/common/iconview/b;->h:Landroid/animation/ValueAnimator;

    iput-object p3, p0, Lcom/honeyspace/ui/common/iconview/b;->i:Lcom/honeyspace/ui/common/iconview/FolderIconView;

    iput p4, p0, Lcom/honeyspace/ui/common/iconview/b;->j:F

    iput p5, p0, Lcom/honeyspace/ui/common/iconview/b;->k:F

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 6

    iget-object v0, p0, Lcom/honeyspace/ui/common/iconview/b;->e:Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/honeyspace/ui/common/iconview/b;->h:Landroid/animation/ValueAnimator;

    iget-object v2, p0, Lcom/honeyspace/ui/common/iconview/b;->i:Lcom/honeyspace/ui/common/iconview/FolderIconView;

    iget v3, p0, Lcom/honeyspace/ui/common/iconview/b;->j:F

    iget v4, p0, Lcom/honeyspace/ui/common/iconview/b;->k:F

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lcom/honeyspace/ui/common/iconview/FolderIconView;->h(Ljava/util/ArrayList;Landroid/animation/ValueAnimator;Lcom/honeyspace/ui/common/iconview/FolderIconView;FFLandroid/animation/ValueAnimator;)V

    return-void
.end method
