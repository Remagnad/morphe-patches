.class final Lcom/honeyspace/ui/common/pagereorder/PageReorder$expansionAnimationBuilder$2;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/pagereorder/PageReorder;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/ui/common/util/VibratorUtil;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/k;",
        "Lum/a;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/honeyspace/ui/common/pagereorder/PageReorder;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/pagereorder/PageReorder;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder$expansionAnimationBuilder$2;->this$0:Lcom/honeyspace/ui/common/pagereorder/PageReorder;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Lcom/honeyspace/ui/common/animation/SpringAnimationBuilder;
    .locals 1

    .line 2
    new-instance v0, Lcom/honeyspace/ui/common/animation/SpringAnimationBuilder;

    iget-object p0, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder$expansionAnimationBuilder$2;->this$0:Lcom/honeyspace/ui/common/pagereorder/PageReorder;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/pagereorder/PageReorder;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/honeyspace/ui/common/animation/SpringAnimationBuilder;-><init>(Landroid/content/Context;)V

    const/high16 p0, 0x43480000    # 200.0f

    .line 3
    invoke-virtual {v0, p0}, Lcom/honeyspace/ui/common/animation/SpringAnimationBuilder;->setStiffness(F)Lcom/honeyspace/ui/common/animation/SpringAnimationBuilder;

    move-result-object p0

    const/high16 v0, 0x3f000000    # 0.5f

    .line 4
    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/animation/SpringAnimationBuilder;->setDampingRatio(F)Lcom/honeyspace/ui/common/animation/SpringAnimationBuilder;

    move-result-object p0

    const v0, 0x3b03126f    # 0.002f

    .line 5
    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/animation/SpringAnimationBuilder;->setMinimumVisibleChange(F)Lcom/honeyspace/ui/common/animation/SpringAnimationBuilder;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/pagereorder/PageReorder$expansionAnimationBuilder$2;->invoke()Lcom/honeyspace/ui/common/animation/SpringAnimationBuilder;

    move-result-object p0

    return-object p0
.end method
