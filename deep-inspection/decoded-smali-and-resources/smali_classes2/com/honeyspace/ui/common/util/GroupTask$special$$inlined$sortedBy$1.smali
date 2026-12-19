.class public final Lcom/honeyspace/ui/common/util/GroupTask$special$$inlined$sortedBy$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/util/GroupTask;-><init>(Ljava/util/List;Lcom/honeyspace/ui/common/util/SplitBounds;ZLjava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/Comparator;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/honeyspace/ui/common/util/GroupTask;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/util/GroupTask;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/util/GroupTask$special$$inlined$sortedBy$1;->this$0:Lcom/honeyspace/ui/common/util/GroupTask;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;)I"
        }
    .end annotation

    check-cast p1, Lcom/android/systemui/shared/recents/model/Task;

    iget-object p1, p1, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    iget p1, p1, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->id:I

    iget-object v0, p0, Lcom/honeyspace/ui/common/util/GroupTask$special$$inlined$sortedBy$1;->this$0:Lcom/honeyspace/ui/common/util/GroupTask;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/util/GroupTask;->getSplitBounds()Lcom/honeyspace/ui/common/util/SplitBounds;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/util/SplitBounds;->getLeftTopTaskId()I

    move-result v0

    const/4 v1, 0x2

    const v2, 0x7fffffff

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-ne p1, v0, :cond_0

    move p1, v4

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/ui/common/util/GroupTask$special$$inlined$sortedBy$1;->this$0:Lcom/honeyspace/ui/common/util/GroupTask;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/util/GroupTask;->getSplitBounds()Lcom/honeyspace/ui/common/util/SplitBounds;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/util/SplitBounds;->getRightBottomTaskId()I

    move-result v0

    if-ne p1, v0, :cond_1

    move p1, v3

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/honeyspace/ui/common/util/GroupTask$special$$inlined$sortedBy$1;->this$0:Lcom/honeyspace/ui/common/util/GroupTask;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/util/GroupTask;->getSplitBounds()Lcom/honeyspace/ui/common/util/SplitBounds;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/util/SplitBounds;->getCellTaskId()I

    move-result v0

    if-ne p1, v0, :cond_2

    move p1, v1

    goto :goto_0

    :cond_2
    move p1, v2

    :goto_0
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    check-cast p2, Lcom/android/systemui/shared/recents/model/Task;

    iget-object p2, p2, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    iget p2, p2, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->id:I

    iget-object v0, p0, Lcom/honeyspace/ui/common/util/GroupTask$special$$inlined$sortedBy$1;->this$0:Lcom/honeyspace/ui/common/util/GroupTask;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/util/GroupTask;->getSplitBounds()Lcom/honeyspace/ui/common/util/SplitBounds;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/util/SplitBounds;->getLeftTopTaskId()I

    move-result v0

    if-ne p2, v0, :cond_3

    move v1, v4

    goto :goto_1

    :cond_3
    iget-object v0, p0, Lcom/honeyspace/ui/common/util/GroupTask$special$$inlined$sortedBy$1;->this$0:Lcom/honeyspace/ui/common/util/GroupTask;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/util/GroupTask;->getSplitBounds()Lcom/honeyspace/ui/common/util/SplitBounds;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/util/SplitBounds;->getRightBottomTaskId()I

    move-result v0

    if-ne p2, v0, :cond_4

    move v1, v3

    goto :goto_1

    :cond_4
    iget-object p0, p0, Lcom/honeyspace/ui/common/util/GroupTask$special$$inlined$sortedBy$1;->this$0:Lcom/honeyspace/ui/common/util/GroupTask;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/util/GroupTask;->getSplitBounds()Lcom/honeyspace/ui/common/util/SplitBounds;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/util/SplitBounds;->getCellTaskId()I

    move-result p0

    if-ne p2, p0, :cond_5

    goto :goto_1

    :cond_5
    move v1, v2

    :goto_1
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p1, p0}, Lgi/k;->q(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p0

    return p0
.end method
