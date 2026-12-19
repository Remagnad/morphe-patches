.class final Lcom/honeyspace/ui/common/FastRecyclerView$setCurrentPageCallback$1;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/FastRecyclerView;->setCurrentPageCallback()V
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
.field final synthetic this$0:Lcom/honeyspace/ui/common/FastRecyclerView;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/FastRecyclerView;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/FastRecyclerView$setCurrentPageCallback$1;->this$0:Lcom/honeyspace/ui/common/FastRecyclerView;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView$setCurrentPageCallback$1;->invoke()V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final invoke()V
    .locals 4

    .line 2
    iget-object v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView$setCurrentPageCallback$1;->this$0:Lcom/honeyspace/ui/common/FastRecyclerView;

    invoke-static {v0}, Lcom/honeyspace/ui/common/FastRecyclerView;->access$getCurrentPage$p(Lcom/honeyspace/ui/common/FastRecyclerView;)I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "setCurrentPageCallback currentPage="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 3
    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerView$setCurrentPageCallback$1;->this$0:Lcom/honeyspace/ui/common/FastRecyclerView;

    invoke-static {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->access$getCurrentPage$p(Lcom/honeyspace/ui/common/FastRecyclerView;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/FastRecyclerView;->snapToPage(I)V

    return-void
.end method
