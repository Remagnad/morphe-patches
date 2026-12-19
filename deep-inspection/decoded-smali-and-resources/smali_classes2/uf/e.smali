.class public final Luf/e;
.super Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;
.source "SourceFile"


# instance fields
.field public final e:Lcom/honeyspace/ui/common/parser/DataParser;

.field public final h:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/parser/DataParser;)V
    .locals 1
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "dataParser"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;-><init>()V

    iput-object p1, p0, Luf/e;->e:Lcom/honeyspace/ui/common/parser/DataParser;

    const-string p1, "DexSpace"

    iput-object p1, p0, Luf/e;->h:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final compose(Landroid/view/ViewGroup;[BLandroid/os/Bundle;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 11

    instance-of v0, p4, Luf/d;

    if-eqz v0, :cond_0

    move-object v0, p4

    check-cast v0, Luf/d;

    iget v1, v0, Luf/d;->l:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Luf/d;->l:I

    goto :goto_0

    :cond_0
    new-instance v0, Luf/d;

    invoke-direct {v0, p0, p4}, Luf/d;-><init>(Luf/e;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p4, v0, Luf/d;->j:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Luf/d;->l:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-object p3, v0, Luf/d;->i:Landroid/os/Bundle;

    iget-object p1, v0, Luf/d;->h:Landroid/view/ViewGroup;

    iget-object p0, v0, Luf/d;->e:Luf/e;

    invoke-static {p4}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p4}, Luh/a;->l0(Ljava/lang/Object;)V

    iput-object p0, v0, Luf/d;->e:Luf/e;

    iput-object p1, v0, Luf/d;->h:Landroid/view/ViewGroup;

    iput-object p3, v0, Luf/d;->i:Landroid/os/Bundle;

    iput v3, v0, Luf/d;->l:I

    invoke-super {p0, p1, p2, p3, v0}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;->compose(Landroid/view/ViewGroup;[BLandroid/os/Bundle;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v1, :cond_3

    return-object v1

    :cond_3
    :goto_1
    move-object v4, p3

    iget-object p2, p0, Luf/e;->e:Lcom/honeyspace/ui/common/parser/DataParser;

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/parser/DataParser;->fillDefaultData()V

    new-instance p2, Lcom/honeyspace/sdk/HoneyInfo;

    const/4 p3, 0x0

    const/4 v7, 0x0

    sget-object p4, Lcom/honeyspace/sdk/HoneyType;->HOME_SCREEN:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {p4}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x1

    const/4 v10, 0x0

    const/4 v6, 0x0

    move-object v5, p2

    invoke-direct/range {v5 .. v10}, Lcom/honeyspace/sdk/HoneyInfo;-><init>(Lcom/honeyspace/sdk/Honey;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/f;)V

    new-instance v7, Lcom/honeyspace/sdk/HoneyData;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;->getHoneyDataSource()Lcom/honeyspace/sdk/database/HoneyDataSource;

    move-result-object v0

    invoke-virtual {p4}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object p4

    sget-object v1, Lcom/honeyspace/sdk/source/DeviceStatusSource;->Companion:Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;->getDISPLAY_MAIN()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v1

    invoke-interface {v0, p4, v1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyGroupData(Ljava/lang/String;Lcom/honeyspace/sdk/database/field/DisplayType;)Ljava/util/List;

    move-result-object p4

    const/4 v0, 0x0

    invoke-interface {p4, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {p4}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x6

    move-object v0, v7

    move-object v6, p3

    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/sdk/HoneyData;-><init>(ILjava/util/List;Landroid/os/Bundle;Landroid/os/Bundle;ILkotlin/jvm/internal/f;)V

    invoke-virtual {p0, p2, v7}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;->createHoney(Lcom/honeyspace/sdk/HoneyInfo;Lcom/honeyspace/sdk/HoneyData;)Lcom/honeyspace/sdk/Honey;

    move-result-object p2

    if-eqz p2, :cond_4

    new-instance p3, Ljava/lang/StringBuilder;

    const-string p4, "honey : "

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p0, p3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-interface {p2}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :cond_4
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final extractSpaceData(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Luf/e;->h:Ljava/lang/String;

    return-object p0
.end method
