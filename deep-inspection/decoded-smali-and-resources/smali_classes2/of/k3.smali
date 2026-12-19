.class public final synthetic Lof/k3;
.super Lkotlin/jvm/internal/a;
.source "SourceFile"

# interfaces
.implements Lum/c;


# direct methods
.method public constructor <init>(Lof/b5;)V
    .locals 7

    const/4 v1, 0x1

    const-class v3, Lof/b5;

    const-string v4, "addEmptyPages"

    const-string v5, "addEmptyPages(I)Lkotlin/Unit;"

    const/16 v6, 0x8

    move-object v0, p0

    move-object v2, p1

    invoke-direct/range {v0 .. v6}, Lkotlin/jvm/internal/a;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    iget-object p0, p0, Lkotlin/jvm/internal/a;->receiver:Ljava/lang/Object;

    check-cast p0, Lof/b5;

    iget-object p0, p0, Lof/b5;->H:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceFastRecyclerView;

    const/4 v0, 0x0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getAdapter()Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;

    move-result-object v1

    if-eqz v1, :cond_0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, p1, :cond_0

    const/4 v4, 0x2

    invoke-static {p0, v3, v2, v4, v0}, Lcom/honeyspace/ui/common/FastRecyclerView;->createViewHolder$default(Lcom/honeyspace/ui/common/FastRecyclerView;IZILjava/lang/Object;)Landroidx/recyclerview/widget/t2;

    move-result-object v4

    invoke-virtual {v1, v4, v3}, Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;->bindViewHolder(Landroidx/recyclerview/widget/t2;I)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0

    :cond_1
    const-string p0, "workspaceFastRecyclerView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0
.end method
