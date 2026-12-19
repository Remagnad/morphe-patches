.class final Lcom/honeyspace/ui/common/FastRecyclerView$scroller$2;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/FastRecyclerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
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
.field final synthetic $context:Landroid/content/Context;

.field final synthetic this$0:Lcom/honeyspace/ui/common/FastRecyclerView;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/ui/common/FastRecyclerView;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/FastRecyclerView$scroller$2;->$context:Landroid/content/Context;

    iput-object p2, p0, Lcom/honeyspace/ui/common/FastRecyclerView$scroller$2;->this$0:Lcom/honeyspace/ui/common/FastRecyclerView;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Lcom/honeyspace/ui/common/util/OverScroller;
    .locals 3

    .line 1
    new-instance v0, Lcom/honeyspace/ui/common/util/OverScroller;

    iget-object v1, p0, Lcom/honeyspace/ui/common/FastRecyclerView$scroller$2;->$context:Landroid/content/Context;

    sget-object v2, Lcom/honeyspace/ui/common/util/FastRecyclerViewAnimUtil;->INSTANCE:Lcom/honeyspace/ui/common/util/FastRecyclerViewAnimUtil;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/util/FastRecyclerViewAnimUtil;->getSCROLL()Landroid/view/animation/Interpolator;

    move-result-object v2

    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerView$scroller$2;->this$0:Lcom/honeyspace/ui/common/FastRecyclerView;

    invoke-static {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->access$getDvfsManager(Lcom/honeyspace/ui/common/FastRecyclerView;)Lcom/honeyspace/common/boost/DvfsManager;

    move-result-object p0

    invoke-direct {v0, v1, v2, p0}, Lcom/honeyspace/ui/common/util/OverScroller;-><init>(Landroid/content/Context;Landroid/view/animation/Interpolator;Lcom/honeyspace/common/boost/DvfsManager;)V

    return-object v0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 2
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView$scroller$2;->invoke()Lcom/honeyspace/ui/common/util/OverScroller;

    move-result-object p0

    return-object p0
.end method
