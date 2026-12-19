.class final Lcom/honeyspace/ui/common/FastRecyclerViewKeyListener$sortedChildren$2;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/FastRecyclerViewKeyListener;->getSortedChildren(Lcn/j;)Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/k;",
        "Lum/c;"
    }
.end annotation


# static fields
.field public static final INSTANCE:Lcom/honeyspace/ui/common/FastRecyclerViewKeyListener$sortedChildren$2;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/ui/common/FastRecyclerViewKeyListener$sortedChildren$2;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/FastRecyclerViewKeyListener$sortedChildren$2;-><init>()V

    sput-object v0, Lcom/honeyspace/ui/common/FastRecyclerViewKeyListener$sortedChildren$2;->INSTANCE:Lcom/honeyspace/ui/common/FastRecyclerViewKeyListener$sortedChildren$2;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Landroid/view/View;)Ljava/lang/Comparable;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            ")",
            "Ljava/lang/Comparable<",
            "*>;"
        }
    .end annotation

    const-string p0, "it"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    const-string p1, "null cannot be cast to non-null type com.honeyspace.ui.common.CellLayout.LayoutParams"

    invoke-static {p0, p1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getY()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Landroid/view/View;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/FastRecyclerViewKeyListener$sortedChildren$2;->invoke(Landroid/view/View;)Ljava/lang/Comparable;

    move-result-object p0

    return-object p0
.end method
