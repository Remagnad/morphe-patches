.class final Lcom/honeyspace/ui/common/pagereorder/PageReorder$getPageRank$1;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/pagereorder/PageReorder;->getPageRank(Lcom/honeyspace/ui/common/FastRecyclerView;Landroid/view/View;)I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/k;",
        "Lum/e;"
    }
.end annotation


# instance fields
.field final synthetic $this_getPageRank:Lcom/honeyspace/ui/common/FastRecyclerView;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/FastRecyclerView;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder$getPageRank$1;->$this_getPageRank:Lcom/honeyspace/ui/common/FastRecyclerView;

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(ILandroid/view/View;)Ljava/lang/Boolean;
    .locals 1

    const-string v0, "<anonymous parameter 1>"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iget-object p0, p0, Lcom/honeyspace/ui/common/pagereorder/PageReorder$getPageRank$1;->$this_getPageRank:Lcom/honeyspace/ui/common/FastRecyclerView;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->isValidCellLayoutRank()Lum/c;

    move-result-object p0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    return-object p0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 2
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    check-cast p2, Landroid/view/View;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/pagereorder/PageReorder$getPageRank$1;->invoke(ILandroid/view/View;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
