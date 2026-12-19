.class public final Lcom/honeyspace/ui/common/data/WidgetListOption;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private addItemToStackedWidget:Lkotlinx/coroutines/flow/MutableSharedFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableSharedFlow<",
            "Lcom/honeyspace/sdk/source/entity/BaseItem;",
            ">;"
        }
    .end annotation
.end field

.field private expandComponentKey:Lcom/honeyspace/sdk/source/entity/ComponentKey;

.field private final filterPackage:Ljava/lang/String;

.field private final filterSpan:[I

.field private final loadSuggestion:Z

.field private searchModeText:Ljava/lang/String;

.field private final stackedWidgetId:I

.field private final state:Lcom/honeyspace/sdk/HoneyState;

.field private final userId:Landroid/os/UserHandle;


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

    invoke-direct/range {v0 .. v11}, Lcom/honeyspace/ui/common/data/WidgetListOption;-><init>(Ljava/lang/String;[ILcom/honeyspace/sdk/HoneyState;ZLandroid/os/UserHandle;Lkotlinx/coroutines/flow/MutableSharedFlow;ILjava/lang/String;Lcom/honeyspace/sdk/source/entity/ComponentKey;ILkotlin/jvm/internal/f;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;[ILcom/honeyspace/sdk/HoneyState;ZLandroid/os/UserHandle;Lkotlinx/coroutines/flow/MutableSharedFlow;ILjava/lang/String;Lcom/honeyspace/sdk/source/entity/ComponentKey;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[I",
            "Lcom/honeyspace/sdk/HoneyState;",
            "Z",
            "Landroid/os/UserHandle;",
            "Lkotlinx/coroutines/flow/MutableSharedFlow<",
            "Lcom/honeyspace/sdk/source/entity/BaseItem;",
            ">;I",
            "Ljava/lang/String;",
            "Lcom/honeyspace/sdk/source/entity/ComponentKey;",
            ")V"
        }
    .end annotation

    const-string v0, "state"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    iput-object p1, p0, Lcom/honeyspace/ui/common/data/WidgetListOption;->filterPackage:Ljava/lang/String;

    .line 4
    iput-object p2, p0, Lcom/honeyspace/ui/common/data/WidgetListOption;->filterSpan:[I

    .line 5
    iput-object p3, p0, Lcom/honeyspace/ui/common/data/WidgetListOption;->state:Lcom/honeyspace/sdk/HoneyState;

    .line 6
    iput-boolean p4, p0, Lcom/honeyspace/ui/common/data/WidgetListOption;->loadSuggestion:Z

    .line 7
    iput-object p5, p0, Lcom/honeyspace/ui/common/data/WidgetListOption;->userId:Landroid/os/UserHandle;

    .line 8
    iput-object p6, p0, Lcom/honeyspace/ui/common/data/WidgetListOption;->addItemToStackedWidget:Lkotlinx/coroutines/flow/MutableSharedFlow;

    .line 9
    iput p7, p0, Lcom/honeyspace/ui/common/data/WidgetListOption;->stackedWidgetId:I

    .line 10
    iput-object p8, p0, Lcom/honeyspace/ui/common/data/WidgetListOption;->searchModeText:Ljava/lang/String;

    .line 11
    iput-object p9, p0, Lcom/honeyspace/ui/common/data/WidgetListOption;->expandComponentKey:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;[ILcom/honeyspace/sdk/HoneyState;ZLandroid/os/UserHandle;Lkotlinx/coroutines/flow/MutableSharedFlow;ILjava/lang/String;Lcom/honeyspace/sdk/source/entity/ComponentKey;ILkotlin/jvm/internal/f;)V
    .locals 1

    and-int/lit8 p11, p10, 0x1

    const/4 v0, 0x0

    if-eqz p11, :cond_0

    move-object p1, v0

    :cond_0
    and-int/lit8 p11, p10, 0x2

    if-eqz p11, :cond_1

    move-object p2, v0

    :cond_1
    and-int/lit8 p11, p10, 0x4

    if-eqz p11, :cond_2

    .line 12
    sget-object p3, Lcom/honeyspace/sdk/HomeScreen$WidgetList;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$WidgetList;

    :cond_2
    and-int/lit8 p11, p10, 0x8

    if-eqz p11, :cond_3

    const/4 p4, 0x1

    :cond_3
    and-int/lit8 p11, p10, 0x10

    if-eqz p11, :cond_4

    move-object p5, v0

    :cond_4
    and-int/lit8 p11, p10, 0x20

    if-eqz p11, :cond_5

    move-object p6, v0

    :cond_5
    and-int/lit8 p11, p10, 0x40

    if-eqz p11, :cond_6

    const/4 p7, -0x1

    :cond_6
    and-int/lit16 p11, p10, 0x80

    if-eqz p11, :cond_7

    move-object p8, v0

    :cond_7
    and-int/lit16 p10, p10, 0x100

    if-eqz p10, :cond_8

    move-object p9, v0

    .line 13
    :cond_8
    invoke-direct/range {p0 .. p9}, Lcom/honeyspace/ui/common/data/WidgetListOption;-><init>(Ljava/lang/String;[ILcom/honeyspace/sdk/HoneyState;ZLandroid/os/UserHandle;Lkotlinx/coroutines/flow/MutableSharedFlow;ILjava/lang/String;Lcom/honeyspace/sdk/source/entity/ComponentKey;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/ui/common/data/WidgetListOption;Ljava/lang/String;[ILcom/honeyspace/sdk/HoneyState;ZLandroid/os/UserHandle;Lkotlinx/coroutines/flow/MutableSharedFlow;ILjava/lang/String;Lcom/honeyspace/sdk/source/entity/ComponentKey;ILjava/lang/Object;)Lcom/honeyspace/ui/common/data/WidgetListOption;
    .locals 10

    move-object v0, p0

    move/from16 v1, p10

    and-int/lit8 v2, v1, 0x1

    if-eqz v2, :cond_0

    iget-object v2, v0, Lcom/honeyspace/ui/common/data/WidgetListOption;->filterPackage:Ljava/lang/String;

    goto :goto_0

    :cond_0
    move-object v2, p1

    :goto_0
    and-int/lit8 v3, v1, 0x2

    if-eqz v3, :cond_1

    iget-object v3, v0, Lcom/honeyspace/ui/common/data/WidgetListOption;->filterSpan:[I

    goto :goto_1

    :cond_1
    move-object v3, p2

    :goto_1
    and-int/lit8 v4, v1, 0x4

    if-eqz v4, :cond_2

    iget-object v4, v0, Lcom/honeyspace/ui/common/data/WidgetListOption;->state:Lcom/honeyspace/sdk/HoneyState;

    goto :goto_2

    :cond_2
    move-object v4, p3

    :goto_2
    and-int/lit8 v5, v1, 0x8

    if-eqz v5, :cond_3

    iget-boolean v5, v0, Lcom/honeyspace/ui/common/data/WidgetListOption;->loadSuggestion:Z

    goto :goto_3

    :cond_3
    move v5, p4

    :goto_3
    and-int/lit8 v6, v1, 0x10

    if-eqz v6, :cond_4

    iget-object v6, v0, Lcom/honeyspace/ui/common/data/WidgetListOption;->userId:Landroid/os/UserHandle;

    goto :goto_4

    :cond_4
    move-object v6, p5

    :goto_4
    and-int/lit8 v7, v1, 0x20

    if-eqz v7, :cond_5

    iget-object v7, v0, Lcom/honeyspace/ui/common/data/WidgetListOption;->addItemToStackedWidget:Lkotlinx/coroutines/flow/MutableSharedFlow;

    goto :goto_5

    :cond_5
    move-object/from16 v7, p6

    :goto_5
    and-int/lit8 v8, v1, 0x40

    if-eqz v8, :cond_6

    iget v8, v0, Lcom/honeyspace/ui/common/data/WidgetListOption;->stackedWidgetId:I

    goto :goto_6

    :cond_6
    move/from16 v8, p7

    :goto_6
    and-int/lit16 v9, v1, 0x80

    if-eqz v9, :cond_7

    iget-object v9, v0, Lcom/honeyspace/ui/common/data/WidgetListOption;->searchModeText:Ljava/lang/String;

    goto :goto_7

    :cond_7
    move-object/from16 v9, p8

    :goto_7
    and-int/lit16 v1, v1, 0x100

    if-eqz v1, :cond_8

    iget-object v1, v0, Lcom/honeyspace/ui/common/data/WidgetListOption;->expandComponentKey:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    goto :goto_8

    :cond_8
    move-object/from16 v1, p9

    :goto_8
    move-object p1, v2

    move-object p2, v3

    move-object p3, v4

    move p4, v5

    move-object p5, v6

    move-object/from16 p6, v7

    move/from16 p7, v8

    move-object/from16 p8, v9

    move-object/from16 p9, v1

    invoke-virtual/range {p0 .. p9}, Lcom/honeyspace/ui/common/data/WidgetListOption;->copy(Ljava/lang/String;[ILcom/honeyspace/sdk/HoneyState;ZLandroid/os/UserHandle;Lkotlinx/coroutines/flow/MutableSharedFlow;ILjava/lang/String;Lcom/honeyspace/sdk/source/entity/ComponentKey;)Lcom/honeyspace/ui/common/data/WidgetListOption;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/data/WidgetListOption;->filterPackage:Ljava/lang/String;

    return-object p0
.end method

.method public final component2()[I
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/data/WidgetListOption;->filterSpan:[I

    return-object p0
.end method

.method public final component3()Lcom/honeyspace/sdk/HoneyState;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/data/WidgetListOption;->state:Lcom/honeyspace/sdk/HoneyState;

    return-object p0
.end method

.method public final component4()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/data/WidgetListOption;->loadSuggestion:Z

    return p0
.end method

.method public final component5()Landroid/os/UserHandle;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/data/WidgetListOption;->userId:Landroid/os/UserHandle;

    return-object p0
.end method

.method public final component6()Lkotlinx/coroutines/flow/MutableSharedFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/MutableSharedFlow<",
            "Lcom/honeyspace/sdk/source/entity/BaseItem;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/data/WidgetListOption;->addItemToStackedWidget:Lkotlinx/coroutines/flow/MutableSharedFlow;

    return-object p0
.end method

.method public final component7()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/data/WidgetListOption;->stackedWidgetId:I

    return p0
.end method

.method public final component8()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/data/WidgetListOption;->searchModeText:Ljava/lang/String;

    return-object p0
.end method

.method public final component9()Lcom/honeyspace/sdk/source/entity/ComponentKey;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/data/WidgetListOption;->expandComponentKey:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    return-object p0
.end method

.method public final copy(Ljava/lang/String;[ILcom/honeyspace/sdk/HoneyState;ZLandroid/os/UserHandle;Lkotlinx/coroutines/flow/MutableSharedFlow;ILjava/lang/String;Lcom/honeyspace/sdk/source/entity/ComponentKey;)Lcom/honeyspace/ui/common/data/WidgetListOption;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[I",
            "Lcom/honeyspace/sdk/HoneyState;",
            "Z",
            "Landroid/os/UserHandle;",
            "Lkotlinx/coroutines/flow/MutableSharedFlow<",
            "Lcom/honeyspace/sdk/source/entity/BaseItem;",
            ">;I",
            "Ljava/lang/String;",
            "Lcom/honeyspace/sdk/source/entity/ComponentKey;",
            ")",
            "Lcom/honeyspace/ui/common/data/WidgetListOption;"
        }
    .end annotation

    const-string v0, "state"

    move-object v4, p3

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/honeyspace/ui/common/data/WidgetListOption;

    move-object v1, v0

    move-object v2, p1

    move-object v3, p2

    move v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move/from16 v8, p7

    move-object/from16 v9, p8

    move-object/from16 v10, p9

    invoke-direct/range {v1 .. v10}, Lcom/honeyspace/ui/common/data/WidgetListOption;-><init>(Ljava/lang/String;[ILcom/honeyspace/sdk/HoneyState;ZLandroid/os/UserHandle;Lkotlinx/coroutines/flow/MutableSharedFlow;ILjava/lang/String;Lcom/honeyspace/sdk/source/entity/ComponentKey;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 0

    invoke-super {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public final getAddItemToStackedWidget()Lkotlinx/coroutines/flow/MutableSharedFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/MutableSharedFlow<",
            "Lcom/honeyspace/sdk/source/entity/BaseItem;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/data/WidgetListOption;->addItemToStackedWidget:Lkotlinx/coroutines/flow/MutableSharedFlow;

    return-object p0
.end method

.method public final getExpandComponentKey()Lcom/honeyspace/sdk/source/entity/ComponentKey;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/data/WidgetListOption;->expandComponentKey:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    return-object p0
.end method

.method public final getFilterPackage()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/data/WidgetListOption;->filterPackage:Ljava/lang/String;

    return-object p0
.end method

.method public final getFilterSpan()[I
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/data/WidgetListOption;->filterSpan:[I

    return-object p0
.end method

.method public final getLoadSuggestion()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/data/WidgetListOption;->loadSuggestion:Z

    return p0
.end method

.method public final getSearchModeText()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/data/WidgetListOption;->searchModeText:Ljava/lang/String;

    return-object p0
.end method

.method public final getStackedWidgetId()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/data/WidgetListOption;->stackedWidgetId:I

    return p0
.end method

.method public final getState()Lcom/honeyspace/sdk/HoneyState;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/data/WidgetListOption;->state:Lcom/honeyspace/sdk/HoneyState;

    return-object p0
.end method

.method public final getUserId()Landroid/os/UserHandle;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/data/WidgetListOption;->userId:Landroid/os/UserHandle;

    return-object p0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/ui/common/data/WidgetListOption;->filterPackage:Ljava/lang/String;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/honeyspace/ui/common/data/WidgetListOption;->filterSpan:[I

    if-eqz v2, :cond_1

    invoke-static {v2}, Ljava/util/Arrays;->hashCode([I)I

    move-result v1

    :cond_1
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/honeyspace/ui/common/data/WidgetListOption;->state:Lcom/honeyspace/sdk/HoneyState;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/data/WidgetListOption;->loadSuggestion:Z

    invoke-static {p0}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result p0

    add-int/2addr p0, v1

    return p0
.end method

.method public final setAddItemToStackedWidget(Lkotlinx/coroutines/flow/MutableSharedFlow;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/flow/MutableSharedFlow<",
            "Lcom/honeyspace/sdk/source/entity/BaseItem;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/ui/common/data/WidgetListOption;->addItemToStackedWidget:Lkotlinx/coroutines/flow/MutableSharedFlow;

    return-void
.end method

.method public final setExpandComponentKey(Lcom/honeyspace/sdk/source/entity/ComponentKey;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/data/WidgetListOption;->expandComponentKey:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    return-void
.end method

.method public final setSearchModeText(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/data/WidgetListOption;->searchModeText:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 7

    iget-object v0, p0, Lcom/honeyspace/ui/common/data/WidgetListOption;->state:Lcom/honeyspace/sdk/HoneyState;

    iget-object v1, p0, Lcom/honeyspace/ui/common/data/WidgetListOption;->filterSpan:[I

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    const/4 v3, 0x0

    aget v1, v1, v3

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_0

    :cond_0
    move-object v1, v2

    :goto_0
    iget-object v3, p0, Lcom/honeyspace/ui/common/data/WidgetListOption;->filterSpan:[I

    if-eqz v3, :cond_1

    const/4 v2, 0x1

    aget v2, v3, v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    :cond_1
    iget-object v3, p0, Lcom/honeyspace/ui/common/data/WidgetListOption;->filterPackage:Ljava/lang/String;

    iget-object v4, p0, Lcom/honeyspace/ui/common/data/WidgetListOption;->searchModeText:Ljava/lang/String;

    iget-object p0, p0, Lcom/honeyspace/ui/common/data/WidgetListOption;->expandComponentKey:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "option: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
