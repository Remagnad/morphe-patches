.class public final Lhc/m1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public synthetic e:Ljava/lang/Object;

.field public final synthetic h:Lhc/q1;


# direct methods
.method public constructor <init>(Lhc/q1;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lhc/m1;->h:Lhc/q1;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance v0, Lhc/m1;

    iget-object p0, p0, Lhc/m1;->h:Lhc/q1;

    invoke-direct {v0, p0, p2}, Lhc/m1;-><init>(Lhc/q1;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lhc/m1;->e:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lmm/f;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lhc/m1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lhc/m1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lhc/m1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lhc/m1;->e:Ljava/lang/Object;

    check-cast p1, Lmm/f;

    iget-object v0, p1, Lmm/f;->e:Ljava/lang/Object;

    check-cast v0, Lcom/honeyspace/sdk/source/entity/AccessibilityMoveItemData;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/AccessibilityMoveItemData;->getSender()Lcom/honeyspace/sdk/source/entity/MoveItemFrom;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/sdk/source/entity/MoveItemFrom;->WORKSPACE:Lcom/honeyspace/sdk/source/entity/MoveItemFrom;

    if-ne v0, v1, :cond_a

    iget-object v0, p1, Lmm/f;->h:Ljava/lang/Object;

    check-cast v0, Landroid/os/Bundle;

    const-string v1, "actionMenu"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_a

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    const-string v5, "Y"

    const-string v6, "X"

    const-string v7, "hotseatAdapter"

    iget-object p0, p0, Lhc/m1;->h:Lhc/q1;

    iget-object p1, p1, Lmm/f;->e:Ljava/lang/Object;

    sparse-switch v2, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-string v2, "DONE"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_0

    :cond_0
    check-cast p1, Lcom/honeyspace/sdk/source/entity/AccessibilityMoveItemData;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/AccessibilityMoveItemData;->getIconView()Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_a

    iget-object p0, p0, Lhc/q1;->E:Lhc/h0;

    if-eqz p0, :cond_1

    invoke-virtual {v0, v6}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v5}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    move-result v0

    iget-object p0, p0, Lhc/h0;->F:Lhc/d0;

    invoke-virtual {p0, p1, v1, v0, v4}, Lhc/d0;->moveItem(Landroid/view/View;IIZ)V

    goto/16 :goto_0

    :cond_1
    invoke-static {v7}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :sswitch_1
    const-string v2, "MOVE_THIS"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    goto/16 :goto_0

    :cond_2
    iget-object p0, p0, Lhc/q1;->E:Lhc/h0;

    if-eqz p0, :cond_3

    check-cast p1, Lcom/honeyspace/sdk/source/entity/AccessibilityMoveItemData;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/AccessibilityMoveItemData;->getIconView()Landroid/view/View;

    move-result-object p1

    iget-object p0, p0, Lhc/h0;->F:Lhc/d0;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p0, p1, v0}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction$DefaultImpls;->checkPosition(Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;Landroid/view/View;Landroid/os/Bundle;)V

    goto/16 :goto_0

    :cond_3
    invoke-static {v7}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :sswitch_2
    const-string v2, "CREATE_FOLDER"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    goto :goto_0

    :cond_4
    check-cast p1, Lcom/honeyspace/sdk/source/entity/AccessibilityMoveItemData;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/AccessibilityMoveItemData;->getIconView()Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_a

    iget-object p0, p0, Lhc/q1;->E:Lhc/h0;

    if-eqz p0, :cond_5

    invoke-virtual {v0, v6}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v5}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    move-result v0

    iget-object p0, p0, Lhc/h0;->F:Lhc/d0;

    invoke-virtual {p0, p1, v1, v0, v4}, Lhc/d0;->createFolder(Landroid/view/View;IIZ)V

    goto :goto_0

    :cond_5
    invoke-static {v7}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :sswitch_3
    const-string v2, "ADD_TO_FOLDER"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    goto :goto_0

    :cond_6
    check-cast p1, Lcom/honeyspace/sdk/source/entity/AccessibilityMoveItemData;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/AccessibilityMoveItemData;->getIconView()Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_a

    iget-object p0, p0, Lhc/q1;->E:Lhc/h0;

    if-eqz p0, :cond_7

    invoke-virtual {v0, v6}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v5}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    move-result v0

    iget-object p0, p0, Lhc/h0;->F:Lhc/d0;

    invoke-virtual {p0, p1, v1, v0, v4}, Lhc/d0;->addToFolder(Landroid/view/View;IIZ)V

    goto :goto_0

    :cond_7
    invoke-static {v7}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :sswitch_4
    const-string v0, "REMOVE"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    goto :goto_0

    :cond_8
    iget-object p0, p0, Lhc/q1;->E:Lhc/h0;

    if-eqz p0, :cond_9

    check-cast p1, Lcom/honeyspace/sdk/source/entity/AccessibilityMoveItemData;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/AccessibilityMoveItemData;->getIconView()Landroid/view/View;

    move-result-object p1

    iget-object p0, p0, Lhc/h0;->F:Lhc/d0;

    invoke-virtual {p0, p1}, Lhc/d0;->removeItem(Landroid/view/View;)V

    goto :goto_0

    :cond_9
    invoke-static {v7}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_a
    :goto_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0

    :sswitch_data_0
    .sparse-switch
        -0x7022137c -> :sswitch_4
        -0x5f39a38c -> :sswitch_3
        -0x30fedaef -> :sswitch_2
        -0x187579b4 -> :sswitch_1
        0x201b82 -> :sswitch_0
    .end sparse-switch
.end method
