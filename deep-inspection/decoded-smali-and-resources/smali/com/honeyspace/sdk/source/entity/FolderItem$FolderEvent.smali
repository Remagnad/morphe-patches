.class public final Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/sdk/source/entity/FolderItem;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "FolderEvent"
.end annotation


# instance fields
.field private final addItemToLastRank:Lkotlinx/coroutines/flow/MutableSharedFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableSharedFlow<",
            "Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;",
            ">;"
        }
    .end annotation
.end field

.field private labelChanged:Lum/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/c;"
        }
    .end annotation
.end field

.field private final lockOrUnLock:Lkotlinx/coroutines/flow/MutableSharedFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableSharedFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final notifyItemChanged:Lkotlinx/coroutines/flow/MutableSharedFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableSharedFlow<",
            "Lmm/n;",
            ">;"
        }
    .end annotation
.end field

.field private removeFolder:Lum/e;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/e;"
        }
    .end annotation
.end field

.field private final removeItem:Lkotlinx/coroutines/flow/MutableSharedFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableSharedFlow<",
            "Lcom/honeyspace/sdk/source/entity/FolderItem$RemoveItem;",
            ">;"
        }
    .end annotation
.end field

.field private removeLockedFolder:Lum/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/a;"
        }
    .end annotation
.end field

.field private final updateColor:Lkotlinx/coroutines/flow/MutableSharedFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableSharedFlow<",
            "Lcom/honeyspace/sdk/source/entity/FolderItem;",
            ">;"
        }
    .end annotation
.end field

.field private final updateLabel:Lkotlinx/coroutines/flow/MutableSharedFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableSharedFlow<",
            "Ljava/lang/CharSequence;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 12

    .line 1
    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/16 v10, 0x1ff

    const/4 v11, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v11}, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;-><init>(Lum/e;Lum/a;Lum/c;Lkotlinx/coroutines/flow/MutableSharedFlow;Lkotlinx/coroutines/flow/MutableSharedFlow;Lkotlinx/coroutines/flow/MutableSharedFlow;Lkotlinx/coroutines/flow/MutableSharedFlow;Lkotlinx/coroutines/flow/MutableSharedFlow;Lkotlinx/coroutines/flow/MutableSharedFlow;ILkotlin/jvm/internal/f;)V

    return-void
.end method

.method public constructor <init>(Lum/e;Lum/a;Lum/c;Lkotlinx/coroutines/flow/MutableSharedFlow;Lkotlinx/coroutines/flow/MutableSharedFlow;Lkotlinx/coroutines/flow/MutableSharedFlow;Lkotlinx/coroutines/flow/MutableSharedFlow;Lkotlinx/coroutines/flow/MutableSharedFlow;Lkotlinx/coroutines/flow/MutableSharedFlow;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/e;",
            "Lum/a;",
            "Lum/c;",
            "Lkotlinx/coroutines/flow/MutableSharedFlow<",
            "Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;",
            ">;",
            "Lkotlinx/coroutines/flow/MutableSharedFlow<",
            "Lcom/honeyspace/sdk/source/entity/FolderItem;",
            ">;",
            "Lkotlinx/coroutines/flow/MutableSharedFlow<",
            "Ljava/lang/CharSequence;",
            ">;",
            "Lkotlinx/coroutines/flow/MutableSharedFlow<",
            "Lcom/honeyspace/sdk/source/entity/FolderItem$RemoveItem;",
            ">;",
            "Lkotlinx/coroutines/flow/MutableSharedFlow<",
            "Ljava/lang/Boolean;",
            ">;",
            "Lkotlinx/coroutines/flow/MutableSharedFlow<",
            "Lmm/n;",
            ">;)V"
        }
    .end annotation

    const-string v0, "removeFolder"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "removeLockedFolder"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "labelChanged"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "addItemToLastRank"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "updateColor"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "updateLabel"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "removeItem"

    invoke-static {p7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "lockOrUnLock"

    invoke-static {p8, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "notifyItemChanged"

    invoke-static {p9, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    iput-object p1, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->removeFolder:Lum/e;

    .line 4
    iput-object p2, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->removeLockedFolder:Lum/a;

    .line 5
    iput-object p3, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->labelChanged:Lum/c;

    .line 6
    iput-object p4, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->addItemToLastRank:Lkotlinx/coroutines/flow/MutableSharedFlow;

    .line 7
    iput-object p5, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->updateColor:Lkotlinx/coroutines/flow/MutableSharedFlow;

    .line 8
    iput-object p6, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->updateLabel:Lkotlinx/coroutines/flow/MutableSharedFlow;

    .line 9
    iput-object p7, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->removeItem:Lkotlinx/coroutines/flow/MutableSharedFlow;

    .line 10
    iput-object p8, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->lockOrUnLock:Lkotlinx/coroutines/flow/MutableSharedFlow;

    .line 11
    iput-object p9, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->notifyItemChanged:Lkotlinx/coroutines/flow/MutableSharedFlow;

    return-void
.end method

.method public synthetic constructor <init>(Lum/e;Lum/a;Lum/c;Lkotlinx/coroutines/flow/MutableSharedFlow;Lkotlinx/coroutines/flow/MutableSharedFlow;Lkotlinx/coroutines/flow/MutableSharedFlow;Lkotlinx/coroutines/flow/MutableSharedFlow;Lkotlinx/coroutines/flow/MutableSharedFlow;Lkotlinx/coroutines/flow/MutableSharedFlow;ILkotlin/jvm/internal/f;)V
    .locals 13

    move/from16 v0, p10

    and-int/lit8 v1, v0, 0x1

    if-eqz v1, :cond_0

    .line 12
    sget-object v1, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent$1;->INSTANCE:Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent$1;

    goto :goto_0

    :cond_0
    move-object v1, p1

    :goto_0
    and-int/lit8 v2, v0, 0x2

    if-eqz v2, :cond_1

    .line 13
    sget-object v2, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent$2;->INSTANCE:Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent$2;

    goto :goto_1

    :cond_1
    move-object v2, p2

    :goto_1
    and-int/lit8 v3, v0, 0x4

    if-eqz v3, :cond_2

    .line 14
    sget-object v3, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent$3;->INSTANCE:Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent$3;

    goto :goto_2

    :cond_2
    move-object/from16 v3, p3

    :goto_2
    and-int/lit8 v4, v0, 0x8

    const/4 v5, 0x5

    const/16 v6, 0x40

    const/4 v7, 0x0

    const/4 v8, 0x0

    if-eqz v4, :cond_3

    .line 15
    invoke-static {v7, v6, v8, v5, v8}, Lkotlinx/coroutines/flow/SharedFlowKt;->MutableSharedFlow$default(IILkotlinx/coroutines/channels/BufferOverflow;ILjava/lang/Object;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v4

    goto :goto_3

    :cond_3
    move-object/from16 v4, p4

    :goto_3
    and-int/lit8 v9, v0, 0x10

    const/4 v10, 0x7

    if-eqz v9, :cond_4

    .line 16
    invoke-static {v7, v7, v8, v10, v8}, Lkotlinx/coroutines/flow/SharedFlowKt;->MutableSharedFlow$default(IILkotlinx/coroutines/channels/BufferOverflow;ILjava/lang/Object;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v9

    goto :goto_4

    :cond_4
    move-object/from16 v9, p5

    :goto_4
    and-int/lit8 v11, v0, 0x20

    if-eqz v11, :cond_5

    .line 17
    invoke-static {v7, v7, v8, v10, v8}, Lkotlinx/coroutines/flow/SharedFlowKt;->MutableSharedFlow$default(IILkotlinx/coroutines/channels/BufferOverflow;ILjava/lang/Object;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v11

    goto :goto_5

    :cond_5
    move-object/from16 v11, p6

    :goto_5
    and-int/lit8 v12, v0, 0x40

    if-eqz v12, :cond_6

    .line 18
    invoke-static {v7, v6, v8, v5, v8}, Lkotlinx/coroutines/flow/SharedFlowKt;->MutableSharedFlow$default(IILkotlinx/coroutines/channels/BufferOverflow;ILjava/lang/Object;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v5

    goto :goto_6

    :cond_6
    move-object/from16 v5, p7

    :goto_6
    and-int/lit16 v6, v0, 0x80

    if-eqz v6, :cond_7

    .line 19
    invoke-static {v7, v7, v8, v10, v8}, Lkotlinx/coroutines/flow/SharedFlowKt;->MutableSharedFlow$default(IILkotlinx/coroutines/channels/BufferOverflow;ILjava/lang/Object;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v6

    goto :goto_7

    :cond_7
    move-object/from16 v6, p8

    :goto_7
    and-int/lit16 v0, v0, 0x100

    if-eqz v0, :cond_8

    .line 20
    invoke-static {v7, v7, v8, v10, v8}, Lkotlinx/coroutines/flow/SharedFlowKt;->MutableSharedFlow$default(IILkotlinx/coroutines/channels/BufferOverflow;ILjava/lang/Object;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v0

    goto :goto_8

    :cond_8
    move-object/from16 v0, p9

    :goto_8
    move-object p1, v1

    move-object p2, v2

    move-object/from16 p3, v3

    move-object/from16 p4, v4

    move-object/from16 p5, v9

    move-object/from16 p6, v11

    move-object/from16 p7, v5

    move-object/from16 p8, v6

    move-object/from16 p9, v0

    .line 21
    invoke-direct/range {p0 .. p9}, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;-><init>(Lum/e;Lum/a;Lum/c;Lkotlinx/coroutines/flow/MutableSharedFlow;Lkotlinx/coroutines/flow/MutableSharedFlow;Lkotlinx/coroutines/flow/MutableSharedFlow;Lkotlinx/coroutines/flow/MutableSharedFlow;Lkotlinx/coroutines/flow/MutableSharedFlow;Lkotlinx/coroutines/flow/MutableSharedFlow;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;Lum/e;Lum/a;Lum/c;Lkotlinx/coroutines/flow/MutableSharedFlow;Lkotlinx/coroutines/flow/MutableSharedFlow;Lkotlinx/coroutines/flow/MutableSharedFlow;Lkotlinx/coroutines/flow/MutableSharedFlow;Lkotlinx/coroutines/flow/MutableSharedFlow;Lkotlinx/coroutines/flow/MutableSharedFlow;ILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;
    .locals 10

    move-object v0, p0

    move/from16 v1, p10

    and-int/lit8 v2, v1, 0x1

    if-eqz v2, :cond_0

    iget-object v2, v0, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->removeFolder:Lum/e;

    goto :goto_0

    :cond_0
    move-object v2, p1

    :goto_0
    and-int/lit8 v3, v1, 0x2

    if-eqz v3, :cond_1

    iget-object v3, v0, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->removeLockedFolder:Lum/a;

    goto :goto_1

    :cond_1
    move-object v3, p2

    :goto_1
    and-int/lit8 v4, v1, 0x4

    if-eqz v4, :cond_2

    iget-object v4, v0, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->labelChanged:Lum/c;

    goto :goto_2

    :cond_2
    move-object v4, p3

    :goto_2
    and-int/lit8 v5, v1, 0x8

    if-eqz v5, :cond_3

    iget-object v5, v0, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->addItemToLastRank:Lkotlinx/coroutines/flow/MutableSharedFlow;

    goto :goto_3

    :cond_3
    move-object v5, p4

    :goto_3
    and-int/lit8 v6, v1, 0x10

    if-eqz v6, :cond_4

    iget-object v6, v0, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->updateColor:Lkotlinx/coroutines/flow/MutableSharedFlow;

    goto :goto_4

    :cond_4
    move-object v6, p5

    :goto_4
    and-int/lit8 v7, v1, 0x20

    if-eqz v7, :cond_5

    iget-object v7, v0, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->updateLabel:Lkotlinx/coroutines/flow/MutableSharedFlow;

    goto :goto_5

    :cond_5
    move-object/from16 v7, p6

    :goto_5
    and-int/lit8 v8, v1, 0x40

    if-eqz v8, :cond_6

    iget-object v8, v0, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->removeItem:Lkotlinx/coroutines/flow/MutableSharedFlow;

    goto :goto_6

    :cond_6
    move-object/from16 v8, p7

    :goto_6
    and-int/lit16 v9, v1, 0x80

    if-eqz v9, :cond_7

    iget-object v9, v0, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->lockOrUnLock:Lkotlinx/coroutines/flow/MutableSharedFlow;

    goto :goto_7

    :cond_7
    move-object/from16 v9, p8

    :goto_7
    and-int/lit16 v1, v1, 0x100

    if-eqz v1, :cond_8

    iget-object v1, v0, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->notifyItemChanged:Lkotlinx/coroutines/flow/MutableSharedFlow;

    goto :goto_8

    :cond_8
    move-object/from16 v1, p9

    :goto_8
    move-object p1, v2

    move-object p2, v3

    move-object p3, v4

    move-object p4, v5

    move-object p5, v6

    move-object/from16 p6, v7

    move-object/from16 p7, v8

    move-object/from16 p8, v9

    move-object/from16 p9, v1

    invoke-virtual/range {p0 .. p9}, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->copy(Lum/e;Lum/a;Lum/c;Lkotlinx/coroutines/flow/MutableSharedFlow;Lkotlinx/coroutines/flow/MutableSharedFlow;Lkotlinx/coroutines/flow/MutableSharedFlow;Lkotlinx/coroutines/flow/MutableSharedFlow;Lkotlinx/coroutines/flow/MutableSharedFlow;Lkotlinx/coroutines/flow/MutableSharedFlow;)Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final component1()Lum/e;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lum/e;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->removeFolder:Lum/e;

    return-object p0
.end method

.method public final component2()Lum/a;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lum/a;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->removeLockedFolder:Lum/a;

    return-object p0
.end method

.method public final component3()Lum/c;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lum/c;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->labelChanged:Lum/c;

    return-object p0
.end method

.method public final component4()Lkotlinx/coroutines/flow/MutableSharedFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/MutableSharedFlow<",
            "Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->addItemToLastRank:Lkotlinx/coroutines/flow/MutableSharedFlow;

    return-object p0
.end method

.method public final component5()Lkotlinx/coroutines/flow/MutableSharedFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/MutableSharedFlow<",
            "Lcom/honeyspace/sdk/source/entity/FolderItem;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->updateColor:Lkotlinx/coroutines/flow/MutableSharedFlow;

    return-object p0
.end method

.method public final component6()Lkotlinx/coroutines/flow/MutableSharedFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/MutableSharedFlow<",
            "Ljava/lang/CharSequence;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->updateLabel:Lkotlinx/coroutines/flow/MutableSharedFlow;

    return-object p0
.end method

.method public final component7()Lkotlinx/coroutines/flow/MutableSharedFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/MutableSharedFlow<",
            "Lcom/honeyspace/sdk/source/entity/FolderItem$RemoveItem;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->removeItem:Lkotlinx/coroutines/flow/MutableSharedFlow;

    return-object p0
.end method

.method public final component8()Lkotlinx/coroutines/flow/MutableSharedFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/MutableSharedFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->lockOrUnLock:Lkotlinx/coroutines/flow/MutableSharedFlow;

    return-object p0
.end method

.method public final component9()Lkotlinx/coroutines/flow/MutableSharedFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/MutableSharedFlow<",
            "Lmm/n;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->notifyItemChanged:Lkotlinx/coroutines/flow/MutableSharedFlow;

    return-object p0
.end method

.method public final copy(Lum/e;Lum/a;Lum/c;Lkotlinx/coroutines/flow/MutableSharedFlow;Lkotlinx/coroutines/flow/MutableSharedFlow;Lkotlinx/coroutines/flow/MutableSharedFlow;Lkotlinx/coroutines/flow/MutableSharedFlow;Lkotlinx/coroutines/flow/MutableSharedFlow;Lkotlinx/coroutines/flow/MutableSharedFlow;)Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/e;",
            "Lum/a;",
            "Lum/c;",
            "Lkotlinx/coroutines/flow/MutableSharedFlow<",
            "Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;",
            ">;",
            "Lkotlinx/coroutines/flow/MutableSharedFlow<",
            "Lcom/honeyspace/sdk/source/entity/FolderItem;",
            ">;",
            "Lkotlinx/coroutines/flow/MutableSharedFlow<",
            "Ljava/lang/CharSequence;",
            ">;",
            "Lkotlinx/coroutines/flow/MutableSharedFlow<",
            "Lcom/honeyspace/sdk/source/entity/FolderItem$RemoveItem;",
            ">;",
            "Lkotlinx/coroutines/flow/MutableSharedFlow<",
            "Ljava/lang/Boolean;",
            ">;",
            "Lkotlinx/coroutines/flow/MutableSharedFlow<",
            "Lmm/n;",
            ">;)",
            "Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;"
        }
    .end annotation

    const-string v0, "removeFolder"

    move-object v2, p1

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "removeLockedFolder"

    move-object v3, p2

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "labelChanged"

    move-object v4, p3

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "addItemToLastRank"

    move-object v5, p4

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "updateColor"

    move-object/from16 v6, p5

    invoke-static {v6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "updateLabel"

    move-object/from16 v7, p6

    invoke-static {v7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "removeItem"

    move-object/from16 v8, p7

    invoke-static {v8, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "lockOrUnLock"

    move-object/from16 v9, p8

    invoke-static {v9, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "notifyItemChanged"

    move-object/from16 v10, p9

    invoke-static {v10, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;

    move-object v1, v0

    invoke-direct/range {v1 .. v10}, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;-><init>(Lum/e;Lum/a;Lum/c;Lkotlinx/coroutines/flow/MutableSharedFlow;Lkotlinx/coroutines/flow/MutableSharedFlow;Lkotlinx/coroutines/flow/MutableSharedFlow;Lkotlinx/coroutines/flow/MutableSharedFlow;Lkotlinx/coroutines/flow/MutableSharedFlow;Lkotlinx/coroutines/flow/MutableSharedFlow;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;

    iget-object v1, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->removeFolder:Lum/e;

    iget-object v3, p1, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->removeFolder:Lum/e;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->removeLockedFolder:Lum/a;

    iget-object v3, p1, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->removeLockedFolder:Lum/a;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-object v1, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->labelChanged:Lum/c;

    iget-object v3, p1, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->labelChanged:Lum/c;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    :cond_4
    iget-object v1, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->addItemToLastRank:Lkotlinx/coroutines/flow/MutableSharedFlow;

    iget-object v3, p1, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->addItemToLastRank:Lkotlinx/coroutines/flow/MutableSharedFlow;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    return v2

    :cond_5
    iget-object v1, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->updateColor:Lkotlinx/coroutines/flow/MutableSharedFlow;

    iget-object v3, p1, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->updateColor:Lkotlinx/coroutines/flow/MutableSharedFlow;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    return v2

    :cond_6
    iget-object v1, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->updateLabel:Lkotlinx/coroutines/flow/MutableSharedFlow;

    iget-object v3, p1, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->updateLabel:Lkotlinx/coroutines/flow/MutableSharedFlow;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    return v2

    :cond_7
    iget-object v1, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->removeItem:Lkotlinx/coroutines/flow/MutableSharedFlow;

    iget-object v3, p1, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->removeItem:Lkotlinx/coroutines/flow/MutableSharedFlow;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8

    return v2

    :cond_8
    iget-object v1, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->lockOrUnLock:Lkotlinx/coroutines/flow/MutableSharedFlow;

    iget-object v3, p1, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->lockOrUnLock:Lkotlinx/coroutines/flow/MutableSharedFlow;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_9

    return v2

    :cond_9
    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->notifyItemChanged:Lkotlinx/coroutines/flow/MutableSharedFlow;

    iget-object p1, p1, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->notifyItemChanged:Lkotlinx/coroutines/flow/MutableSharedFlow;

    invoke-static {p0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_a

    return v2

    :cond_a
    return v0
.end method

.method public final getAddItemToLastRank()Lkotlinx/coroutines/flow/MutableSharedFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/MutableSharedFlow<",
            "Lcom/honeyspace/sdk/source/entity/FolderItem$AddItemToLastRank;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->addItemToLastRank:Lkotlinx/coroutines/flow/MutableSharedFlow;

    return-object p0
.end method

.method public final getLabelChanged()Lum/c;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lum/c;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->labelChanged:Lum/c;

    return-object p0
.end method

.method public final getLockOrUnLock()Lkotlinx/coroutines/flow/MutableSharedFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/MutableSharedFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->lockOrUnLock:Lkotlinx/coroutines/flow/MutableSharedFlow;

    return-object p0
.end method

.method public final getNotifyItemChanged()Lkotlinx/coroutines/flow/MutableSharedFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/MutableSharedFlow<",
            "Lmm/n;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->notifyItemChanged:Lkotlinx/coroutines/flow/MutableSharedFlow;

    return-object p0
.end method

.method public final getRemoveFolder()Lum/e;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lum/e;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->removeFolder:Lum/e;

    return-object p0
.end method

.method public final getRemoveItem()Lkotlinx/coroutines/flow/MutableSharedFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/MutableSharedFlow<",
            "Lcom/honeyspace/sdk/source/entity/FolderItem$RemoveItem;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->removeItem:Lkotlinx/coroutines/flow/MutableSharedFlow;

    return-object p0
.end method

.method public final getRemoveLockedFolder()Lum/a;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lum/a;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->removeLockedFolder:Lum/a;

    return-object p0
.end method

.method public final getUpdateColor()Lkotlinx/coroutines/flow/MutableSharedFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/MutableSharedFlow<",
            "Lcom/honeyspace/sdk/source/entity/FolderItem;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->updateColor:Lkotlinx/coroutines/flow/MutableSharedFlow;

    return-object p0
.end method

.method public final getUpdateLabel()Lkotlinx/coroutines/flow/MutableSharedFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/MutableSharedFlow<",
            "Ljava/lang/CharSequence;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->updateLabel:Lkotlinx/coroutines/flow/MutableSharedFlow;

    return-object p0
.end method

.method public hashCode()I
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->removeFolder:Lum/e;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->removeLockedFolder:Lum/a;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-object v0, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->labelChanged:Lum/c;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->addItemToLastRank:Lkotlinx/coroutines/flow/MutableSharedFlow;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-object v0, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->updateColor:Lkotlinx/coroutines/flow/MutableSharedFlow;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->updateLabel:Lkotlinx/coroutines/flow/MutableSharedFlow;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-object v0, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->removeItem:Lkotlinx/coroutines/flow/MutableSharedFlow;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->lockOrUnLock:Lkotlinx/coroutines/flow/MutableSharedFlow;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->notifyItemChanged:Lkotlinx/coroutines/flow/MutableSharedFlow;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    add-int/2addr p0, v1

    return p0
.end method

.method public final setLabelChanged(Lum/c;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/c;",
            ")V"
        }
    .end annotation

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->labelChanged:Lum/c;

    return-void
.end method

.method public final setRemoveFolder(Lum/e;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/e;",
            ")V"
        }
    .end annotation

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->removeFolder:Lum/e;

    return-void
.end method

.method public final setRemoveLockedFolder(Lum/a;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/a;",
            ")V"
        }
    .end annotation

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->removeLockedFolder:Lum/a;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 10

    iget-object v0, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->removeFolder:Lum/e;

    iget-object v1, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->removeLockedFolder:Lum/a;

    iget-object v2, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->labelChanged:Lum/c;

    iget-object v3, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->addItemToLastRank:Lkotlinx/coroutines/flow/MutableSharedFlow;

    iget-object v4, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->updateColor:Lkotlinx/coroutines/flow/MutableSharedFlow;

    iget-object v5, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->updateLabel:Lkotlinx/coroutines/flow/MutableSharedFlow;

    iget-object v6, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->removeItem:Lkotlinx/coroutines/flow/MutableSharedFlow;

    iget-object v7, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->lockOrUnLock:Lkotlinx/coroutines/flow/MutableSharedFlow;

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->notifyItemChanged:Lkotlinx/coroutines/flow/MutableSharedFlow;

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "FolderEvent(removeFolder="

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", removeLockedFolder="

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", labelChanged="

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", addItemToLastRank="

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", updateColor="

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", updateLabel="

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", removeItem="

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", lockOrUnLock="

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", notifyItemChanged="

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v8, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
