.class public final Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchOperable$DefaultImpls;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchOperable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "DefaultImpls"
.end annotation


# direct methods
.method public static getTag(Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchOperable;)Ljava/lang/String;
    .locals 0

    const-string p0, "UniversalSwitchOperable"

    return-object p0
.end method

.method private static moveThis(Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchOperable;Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;Landroid/view/View;Landroid/os/Bundle;)V
    .locals 6

    if-nez p3, :cond_0

    return-void

    :cond_0
    const-string v0, "interfaceForMove"

    invoke-virtual {p3, v0}, Landroid/os/Bundle;->getBinder(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    const/4 v1, 0x0

    invoke-interface {p0, v1}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchOperable;->setMoveToOther(Z)V

    const-string v2, "X"

    invoke-virtual {p3, v2}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    move-result v2

    const-string v3, "Y"

    invoke-virtual {p3, v3}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->getAction()Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;

    move-result-object v4

    invoke-interface {p0}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchOperable;->getMoveToOther()Z

    move-result v5

    invoke-interface {v4, p2, v2, v3, v5}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;->moveThis(Landroid/view/View;IIZ)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v3

    const/4 v4, 0x1

    if-nez v3, :cond_2

    move v1, v4

    :cond_2
    if-eqz v1, :cond_3

    return-void

    :cond_3
    const-string v1, "MOVE_TO_OTHER"

    invoke-static {v2, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->getAction()Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;

    move-result-object p1

    invoke-interface {p1, v4, p2, p3}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;->sendMoveToOther(ZLandroid/view/View;Landroid/os/Bundle;)V

    invoke-interface {p0, v4}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchOperable;->setMoveToOther(Z)V

    return-void

    :cond_4
    new-instance p1, Landroid/os/Messenger;

    invoke-direct {p1, v0}, Landroid/os/Messenger;-><init>(Landroid/os/IBinder;)V

    invoke-static {p0, p1, v2}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchOperable$DefaultImpls;->sendMoveAppMessage(Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchOperable;Landroid/os/Messenger;Ljava/lang/String;)V

    return-void
.end method

.method public static operateUniversalSwitchAction(Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchOperable;Landroid/content/Context;Landroid/view/View;Ljava/lang/String;Landroid/os/Bundle;)Lmm/n;
    .locals 11

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "view"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "menu"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p0}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchOperable;->getUniversalSwitchInfo()Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;

    move-result-object v0

    if-eqz v0, :cond_13

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "operateUniversalSwitchAction "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", view:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", bundle:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p3}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    const-string v4, "Y"

    const-string v5, "X"

    sparse-switch v1, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-string p0, "QUICK_OPTIONS"

    invoke-virtual {p3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    goto/16 :goto_0

    :cond_0
    invoke-virtual {v0}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->getAction()Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;

    move-result-object p0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->getAnchorInfo()Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    move-result-object p1

    invoke-interface {p0, p2, p1}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;->openQuickOptions(Landroid/view/View;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)V

    goto/16 :goto_0

    :sswitch_1
    const-string p0, "DELETE_FOLDER"

    invoke-virtual {p3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    goto/16 :goto_0

    :cond_1
    invoke-virtual {v0}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->getAction()Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;

    move-result-object p0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->getAnchorInfo()Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    move-result-object p1

    invoke-interface {p1}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->getItemInfo()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object p1

    invoke-interface {p0, p1}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;->deleteFolder(Lcom/honeyspace/sdk/source/entity/BaseItem;)V

    goto/16 :goto_0

    :sswitch_2
    const-string p0, "REMOVE_FROM_HOME"

    invoke-virtual {p3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    goto/16 :goto_0

    :cond_2
    invoke-virtual {v0}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->getAction()Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;

    move-result-object p0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->getAnchorInfo()Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    move-result-object p1

    invoke-interface {p1}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->getItemInfo()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object p1

    invoke-interface {p0, p1}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;->removeFromHome(Lcom/honeyspace/sdk/source/entity/BaseItem;)V

    goto/16 :goto_0

    :sswitch_3
    const-string p1, "DONE"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    goto/16 :goto_0

    :cond_3
    if-eqz p4, :cond_12

    invoke-interface {p0}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchOperable;->getMoveToOther()Z

    move-result p1

    if-eqz p1, :cond_4

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->getAction()Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;

    move-result-object p1

    invoke-interface {p1, v3, p2, p4}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;->sendMoveToOther(ZLandroid/view/View;Landroid/os/Bundle;)V

    invoke-interface {p0, v2}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchOperable;->setMoveToOther(Z)V

    goto/16 :goto_0

    :cond_4
    invoke-virtual {v0}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->getAction()Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;

    move-result-object p0

    invoke-virtual {p4, v5}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    move-result v6

    invoke-virtual {p4, v4}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    move-result v7

    const/4 v8, 0x0

    const/16 v9, 0x8

    const/4 v10, 0x0

    move-object v4, p0

    move-object v5, p2

    invoke-static/range {v4 .. v10}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction$DefaultImpls;->moveItem$default(Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;Landroid/view/View;IIZILjava/lang/Object;)V

    goto/16 :goto_0

    :sswitch_4
    const-string p0, "HOME_OPTIONS"

    invoke-virtual {p3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5

    goto/16 :goto_0

    :cond_5
    invoke-virtual {v0}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->getAction()Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;->openHomeOptions(Landroid/content/Context;)V

    goto/16 :goto_0

    :sswitch_5
    const-string p1, "MOVE_THIS"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6

    goto/16 :goto_0

    :cond_6
    invoke-static {p0, v0, p2, p4}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchOperable$DefaultImpls;->moveThis(Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchOperable;Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;Landroid/view/View;Landroid/os/Bundle;)V

    goto/16 :goto_0

    :sswitch_6
    const-string p1, "CREATE_FOLDER"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_7

    goto/16 :goto_0

    :cond_7
    if-eqz p4, :cond_12

    invoke-interface {p0}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchOperable;->getMoveToOther()Z

    move-result p1

    if-eqz p1, :cond_8

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->getAction()Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;

    move-result-object p1

    invoke-interface {p1, v3, p2, p4}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;->sendMoveToOther(ZLandroid/view/View;Landroid/os/Bundle;)V

    invoke-interface {p0, v2}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchOperable;->setMoveToOther(Z)V

    goto/16 :goto_0

    :cond_8
    invoke-virtual {v0}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->getAction()Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;

    move-result-object p0

    invoke-virtual {p4, v5}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    move-result v6

    invoke-virtual {p4, v4}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    move-result v7

    const/4 v8, 0x0

    const/16 v9, 0x8

    const/4 v10, 0x0

    move-object v4, p0

    move-object v5, p2

    invoke-static/range {v4 .. v10}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction$DefaultImpls;->createFolder$default(Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;Landroid/view/View;IIZILjava/lang/Object;)V

    goto/16 :goto_0

    :sswitch_7
    const-string p0, "MOVE_TO_LEFT_PAGE"

    invoke-virtual {p3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_9

    goto/16 :goto_0

    :cond_9
    invoke-virtual {v0}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->getAction()Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;->movePreviousPage(Landroid/content/Context;)V

    goto/16 :goto_0

    :sswitch_8
    const-string p1, "ADD_TO_FOLDER"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_a

    goto/16 :goto_0

    :cond_a
    if-eqz p4, :cond_12

    invoke-interface {p0}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchOperable;->getMoveToOther()Z

    move-result p1

    if-eqz p1, :cond_b

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->getAction()Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;

    move-result-object p1

    invoke-interface {p1, v3, p2, p4}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;->sendMoveToOther(ZLandroid/view/View;Landroid/os/Bundle;)V

    invoke-interface {p0, v2}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchOperable;->setMoveToOther(Z)V

    goto/16 :goto_0

    :cond_b
    invoke-virtual {v0}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->getAction()Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;

    move-result-object p0

    invoke-virtual {p4, v5}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    move-result v6

    invoke-virtual {p4, v4}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    move-result v7

    const/4 v8, 0x0

    const/16 v9, 0x8

    const/4 v10, 0x0

    move-object v4, p0

    move-object v5, p2

    invoke-static/range {v4 .. v10}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction$DefaultImpls;->addToFolder$default(Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;Landroid/view/View;IIZILjava/lang/Object;)V

    goto/16 :goto_0

    :sswitch_9
    const-string p0, "DISABLE"

    invoke-virtual {p3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_c

    goto/16 :goto_0

    :cond_c
    invoke-virtual {v0}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->getComponentName()Landroid/content/ComponentName;

    move-result-object p0

    if-nez p0, :cond_d

    goto :goto_0

    :cond_d
    invoke-virtual {v0}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->getAction()Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;

    move-result-object p0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->getAnchorInfo()Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    move-result-object p2

    invoke-interface {p2}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->getItemInfo()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object p2

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->getComponentName()Landroid/content/ComponentName;

    move-result-object p3

    invoke-interface {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;->disable(Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/BaseItem;Landroid/content/ComponentName;)V

    goto :goto_0

    :sswitch_a
    const-string p0, "ADD_TO_HOME"

    invoke-virtual {p3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_e

    goto :goto_0

    :cond_e
    invoke-virtual {v0}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->getAction()Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;

    move-result-object p0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->getAnchorInfo()Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    move-result-object p1

    invoke-interface {p1}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->getItemInfo()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object p1

    invoke-interface {p0, p1}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;->addToHome(Lcom/honeyspace/sdk/source/entity/BaseItem;)V

    goto :goto_0

    :sswitch_b
    const-string p0, "MOVE_TO_RIGHT_PAGE"

    invoke-virtual {p3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_f

    goto :goto_0

    :cond_f
    invoke-virtual {v0}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->getAction()Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;->moveNextPage(Landroid/content/Context;)V

    goto :goto_0

    :sswitch_c
    const-string p0, "UNINSTALL"

    invoke-virtual {p3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_10

    goto :goto_0

    :cond_10
    invoke-virtual {v0}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->getComponentName()Landroid/content/ComponentName;

    move-result-object p0

    if-nez p0, :cond_11

    goto :goto_0

    :cond_11
    invoke-virtual {v0}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->getAction()Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;

    move-result-object p0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->getAnchorInfo()Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    move-result-object p2

    invoke-interface {p2}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->getItemInfo()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object p2

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->getComponentName()Landroid/content/ComponentName;

    move-result-object p3

    invoke-interface {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;->uninstall(Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/BaseItem;Landroid/content/ComponentName;)V

    :cond_12
    :goto_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    goto :goto_1

    :cond_13
    const/4 p0, 0x0

    :goto_1
    return-object p0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x7f31c73e -> :sswitch_c
        -0x7b9dd4b8 -> :sswitch_b
        -0x77f87d9b -> :sswitch_a
        -0x71965138 -> :sswitch_9
        -0x5f39a38c -> :sswitch_8
        -0x5dfc7f4f -> :sswitch_7
        -0x30fedaef -> :sswitch_6
        -0x187579b4 -> :sswitch_5
        -0x60ba8e2 -> :sswitch_4
        0x201b82 -> :sswitch_3
        0xe38e259 -> :sswitch_2
        0x3ce56d82 -> :sswitch_1
        0x46ceca0c -> :sswitch_0
    .end sparse-switch
.end method

.method public static synthetic operateUniversalSwitchAction$default(Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchOperable;Landroid/content/Context;Landroid/view/View;Ljava/lang/String;Landroid/os/Bundle;ILjava/lang/Object;)Lmm/n;
    .locals 0

    if-nez p6, :cond_1

    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_0

    const/4 p4, 0x0

    :cond_0
    invoke-interface {p0, p1, p2, p3, p4}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchOperable;->operateUniversalSwitchAction(Landroid/content/Context;Landroid/view/View;Ljava/lang/String;Landroid/os/Bundle;)Lmm/n;

    move-result-object p0

    return-object p0

    :cond_1
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "Super calls with default arguments not supported in this target, function: operateUniversalSwitchAction"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static sendMoveAppMessage(Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchOperable;Landroid/os/Messenger;Ljava/lang/String;)V
    .locals 3

    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const-string v2, "MOVE_APP"

    invoke-virtual {v1, v2, p2}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    :try_start_0
    invoke-virtual {p1, v0}, Landroid/os/Messenger;->send(Landroid/os/Message;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_0

    const-string p1, "sendMoveAppMessage : RemoteException"

    :cond_0
    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_0
    return-void
.end method
