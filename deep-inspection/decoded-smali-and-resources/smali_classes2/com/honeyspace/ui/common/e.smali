.class public final synthetic Lcom/honeyspace/ui/common/e;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field public final synthetic e:F

.field public final synthetic h:Lkotlin/jvm/internal/v;

.field public final synthetic i:Lcom/honeyspace/ui/common/FastRecyclerView;


# direct methods
.method public synthetic constructor <init>(FLkotlin/jvm/internal/v;Lcom/honeyspace/ui/common/FastRecyclerView;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/honeyspace/ui/common/e;->e:F

    iput-object p2, p0, Lcom/honeyspace/ui/common/e;->h:Lkotlin/jvm/internal/v;

    iput-object p3, p0, Lcom/honeyspace/ui/common/e;->i:Lcom/honeyspace/ui/common/FastRecyclerView;

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/ui/common/e;->h:Lkotlin/jvm/internal/v;

    iget-object v1, p0, Lcom/honeyspace/ui/common/e;->i:Lcom/honeyspace/ui/common/FastRecyclerView;

    iget p0, p0, Lcom/honeyspace/ui/common/e;->e:F

    invoke-static {p0, v0, v1, p1}, Lcom/honeyspace/ui/common/FastRecyclerView;->b(FLkotlin/jvm/internal/v;Lcom/honeyspace/ui/common/FastRecyclerView;Landroid/animation/ValueAnimator;)V

    return-void
.end method
