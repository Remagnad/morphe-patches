.class public abstract Lgf/h;
.super Landroidx/recyclerview/widget/k1;
.source "SourceFile"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroidx/recyclerview/widget/k1;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract a()Lgf/f;
.end method

.method public abstract b()Ljava/util/ArrayList;
.end method

.method public abstract c(Lcom/honeyspace/ui/common/widget/WidgetListData;Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;)V
.end method

.method public final getItemCount()I
    .locals 0

    invoke-virtual {p0}, Lgf/h;->b()Ljava/util/ArrayList;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

    return p0
.end method

.method public final getItemViewType(I)I
    .locals 0

    invoke-virtual {p0}, Lgf/h;->b()Ljava/util/ArrayList;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/widget/WidgetListData;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/widget/WidgetListData;->getType()I

    move-result p0

    return p0
.end method

.method public final onBindViewHolder(Landroidx/recyclerview/widget/t2;I)V
    .locals 2

    check-cast p1, Lgf/b;

    const-string v0, "holder"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lgf/h;->b()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {p0}, Lgf/h;->a()Lgf/f;

    move-result-object v1

    invoke-virtual {p1, p0, v0, v1, p2}, Lgf/b;->q(Landroidx/recyclerview/widget/k1;Ljava/util/ArrayList;Lgf/f;I)V

    return-void
.end method
