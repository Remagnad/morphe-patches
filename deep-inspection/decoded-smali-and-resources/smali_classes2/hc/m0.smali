.class public final synthetic Lhc/m0;
.super Lkotlin/jvm/internal/j;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:I


# direct methods
.method public constructor <init>(ILcom/honeyspace/common/log/LogTag;)V
    .locals 13

    iput p1, p0, Lhc/m0;->e:I

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    const/4 v2, 0x0

    const-class v4, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

    const-string v5, "invalidate"

    const-string v6, "invalidate()V"

    move-object v1, p0

    move-object v3, p2

    invoke-direct/range {v1 .. v6}, Lkotlin/jvm/internal/j;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    const/4 v8, 0x0

    const-class v10, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    const-string v11, "insertHotseatItemStatus"

    const-string v12, "insertHotseatItemStatus()V"

    move-object v7, p0

    move-object v9, p2

    invoke-direct/range {v7 .. v12}, Lkotlin/jvm/internal/j;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1
    const/4 v1, 0x0

    const-class v3, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    const-string v4, "insertHotseatCountLoggingForTaskbar"

    const-string v5, "insertHotseatCountLoggingForTaskbar()V"

    move-object v0, p0

    move-object v2, p2

    invoke-direct/range {v0 .. v5}, Lkotlin/jvm/internal/j;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final bridge synthetic invoke()Ljava/lang/Object;
    .locals 2

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, Lhc/m0;->e:I

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    .line 1
    :pswitch_0
    invoke-virtual {p0}, Lhc/m0;->invoke()V

    return-object v0

    .line 2
    :pswitch_1
    invoke-virtual {p0}, Lhc/m0;->invoke()V

    return-object v0

    .line 3
    :goto_0
    invoke-virtual {p0}, Lhc/m0;->invoke()V

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke()V
    .locals 10

    const/4 v0, 0x4

    const/4 v1, 0x0

    iget v2, p0, Lhc/m0;->e:I

    const-class v3, Lfc/f;

    packed-switch v2, :pswitch_data_0

    goto/16 :goto_2

    .line 4
    :pswitch_0
    iget-object p0, p0, Lkotlin/jvm/internal/c;->receiver:Ljava/lang/Object;

    check-cast p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    sget-object v2, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v2}, Lcom/honeyspace/common/Rune$Companion;->getHOME_SUPPORT_TASKBAR()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 6
    sget-object v2, Lcom/honeyspace/sdk/GlobalSettingKeys;->INSTANCE:Lcom/honeyspace/sdk/GlobalSettingKeys;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getTASK_BAR_ENABLED()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v2

    iget-object v4, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->r:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    invoke-interface {v4, v2}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v2

    invoke-interface {v2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    if-nez v2, :cond_0

    goto :goto_0

    .line 7
    :cond_0
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-nez v2, :cond_1

    goto :goto_1

    .line 8
    :cond_1
    :goto_0
    iget-boolean v2, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->X:Z

    if-eqz v2, :cond_2

    goto :goto_1

    .line 9
    :cond_2
    iget-object v2, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->P:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    const-string v4, "9002"

    invoke-static {p0, v4, v2, v1, v0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->O(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;Ljava/lang/String;ILjava/lang/String;I)V

    .line 10
    const-class v2, Lfc/c;

    invoke-static {v2}, Lkotlin/jvm/internal/a0;->a(Ljava/lang/Class;)Lkotlin/jvm/internal/e;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->I(Lkotlin/jvm/internal/e;)I

    move-result v2

    const-string v4, "9003"

    .line 11
    invoke-static {p0, v4, v2, v1, v0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->O(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;Ljava/lang/String;ILjava/lang/String;I)V

    .line 12
    const-class v2, Lfc/h;

    invoke-static {v2}, Lkotlin/jvm/internal/a0;->a(Ljava/lang/Class;)Lkotlin/jvm/internal/e;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->I(Lkotlin/jvm/internal/e;)I

    move-result v2

    const-string v4, "9004"

    .line 13
    invoke-static {p0, v4, v2, v1, v0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->O(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;Ljava/lang/String;ILjava/lang/String;I)V

    .line 14
    const-class v2, Lfc/e;

    invoke-static {v2}, Lkotlin/jvm/internal/a0;->a(Ljava/lang/Class;)Lkotlin/jvm/internal/e;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->I(Lkotlin/jvm/internal/e;)I

    move-result v2

    const-string v4, "9005"

    .line 15
    invoke-static {p0, v4, v2, v1, v0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->O(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;Ljava/lang/String;ILjava/lang/String;I)V

    .line 16
    const-class v2, Lfc/g;

    invoke-static {v2}, Lkotlin/jvm/internal/a0;->a(Ljava/lang/Class;)Lkotlin/jvm/internal/e;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->I(Lkotlin/jvm/internal/e;)I

    move-result v2

    const-string v4, "9006"

    .line 17
    invoke-static {p0, v4, v2, v1, v0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->O(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;Ljava/lang/String;ILjava/lang/String;I)V

    .line 18
    invoke-static {v3}, Lkotlin/jvm/internal/a0;->a(Ljava/lang/Class;)Lkotlin/jvm/internal/e;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->I(Lkotlin/jvm/internal/e;)I

    move-result v2

    const-string v3, "9007"

    .line 19
    invoke-static {p0, v3, v2, v1, v0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->O(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;Ljava/lang/String;ILjava/lang/String;I)V

    :cond_3
    :goto_1
    return-void

    .line 20
    :pswitch_1
    iget-object p0, p0, Lkotlin/jvm/internal/c;->receiver:Ljava/lang/Object;

    check-cast p0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void

    .line 21
    :goto_2
    iget-object p0, p0, Lkotlin/jvm/internal/c;->receiver:Ljava/lang/Object;

    check-cast p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 22
    invoke-static {v3}, Lkotlin/jvm/internal/a0;->a(Ljava/lang/Class;)Lkotlin/jvm/internal/e;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->I(Lkotlin/jvm/internal/e;)I

    move-result v2

    const-string v3, "0021"

    .line 23
    invoke-static {p0, v3, v2, v1, v0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->O(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;Ljava/lang/String;ILjava/lang/String;I)V

    .line 24
    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->P:Ljava/util/ArrayList;

    .line 25
    new-instance v2, Lhb/a0;

    const/16 v3, 0xd

    invoke-direct {v2, v3}, Lhb/a0;-><init>(I)V

    invoke-static {v0, v2}, Lnm/m;->R0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v0

    .line 26
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lfc/i;

    .line 27
    instance-of v3, v2, Lfc/c;

    const/4 v4, 0x0

    const-string v5, ""

    if-eqz v3, :cond_4

    .line 28
    move-object v3, v2

    check-cast v3, Lfc/c;

    .line 29
    iget-object v3, v3, Lfc/c;->j:Lcom/honeyspace/sdk/source/entity/AppItem;

    .line 30
    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object v3

    goto/16 :goto_7

    .line 31
    :cond_4
    instance-of v3, v2, Lfc/f;

    if-eqz v3, :cond_5

    const-string v3, "Folder"

    goto/16 :goto_7

    .line 32
    :cond_5
    instance-of v3, v2, Lfc/e;

    if-eqz v3, :cond_7

    .line 33
    move-object v3, v2

    check-cast v3, Lfc/e;

    .line 34
    iget-object v3, v3, Lfc/e;->j:Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    .line 35
    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->getExtraComponentName()Landroid/content/ComponentName;

    move-result-object v3

    if-eqz v3, :cond_6

    invoke-virtual {v3}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v3

    goto :goto_4

    :cond_6
    move-object v3, v1

    :goto_4
    const-string v6, "_DeepShortcut"

    .line 36
    invoke-static {v3, v6}, Lcom/honeyspace/ui/common/parser/a;->j(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto/16 :goto_7

    .line 37
    :cond_7
    instance-of v3, v2, Lfc/h;

    if-eqz v3, :cond_9

    .line 38
    move-object v3, v2

    check-cast v3, Lfc/h;

    .line 39
    iget-object v3, v3, Lfc/h;->j:Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    .line 40
    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->getExtraComponentName()Landroid/content/ComponentName;

    move-result-object v3

    if-eqz v3, :cond_8

    invoke-virtual {v3}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v3

    goto :goto_5

    :cond_8
    move-object v3, v1

    :goto_5
    const-string v6, "_Shortcut"

    .line 41
    invoke-static {v3, v6}, Lcom/honeyspace/ui/common/parser/a;->j(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto :goto_7

    .line 42
    :cond_9
    instance-of v3, v2, Lfc/g;

    if-eqz v3, :cond_c

    .line 43
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 44
    move-object v6, v2

    check-cast v6, Lfc/g;

    .line 45
    iget-object v6, v6, Lfc/g;->j:Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    .line 46
    invoke-virtual {v6}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->getChildren()Ljava/util/List;

    move-result-object v6

    .line 47
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v7

    if-nez v7, :cond_a

    goto :goto_3

    .line 48
    :cond_a
    invoke-interface {v6, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairAppChildren;

    invoke-virtual {v7}, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairAppChildren;->getComponentKey()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v7

    invoke-virtual {v7}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 49
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v7

    const/4 v8, 0x1

    :goto_6
    if-ge v8, v7, :cond_b

    const-string v9, "_"

    .line 50
    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 51
    invoke-interface {v6, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairAppChildren;

    invoke-virtual {v9}, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairAppChildren;->getComponentKey()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v9

    invoke-virtual {v9}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v8, v8, 0x1

    goto :goto_6

    :cond_b
    const-string v6, "_PairedShortcut"

    .line 52
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 53
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v6, "stringBuilder.toString()"

    invoke-static {v3, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_7

    :cond_c
    move-object v3, v5

    .line 54
    :goto_7
    invoke-static {v3, v5}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_d

    goto/16 :goto_3

    .line 55
    :cond_d
    invoke-virtual {v2}, Lfc/i;->c()I

    move-result v2

    packed-switch v2, :pswitch_data_1

    goto :goto_9

    :pswitch_2
    const-string v2, "0099"

    goto :goto_8

    :pswitch_3
    const-string v2, "0098"

    goto :goto_8

    :pswitch_4
    const-string v2, "0097"

    goto :goto_8

    :pswitch_5
    const-string v2, "0096"

    goto :goto_8

    :pswitch_6
    const-string v2, "0095"

    goto :goto_8

    :pswitch_7
    const-string v2, "0094"

    goto :goto_8

    :pswitch_8
    const-string v2, "0093"

    goto :goto_8

    :pswitch_9
    const-string v2, "0068"

    goto :goto_8

    :pswitch_a
    const-string v2, "0067"

    goto :goto_8

    :pswitch_b
    const-string v2, "0046"

    goto :goto_8

    :pswitch_c
    const-string v2, "0045"

    goto :goto_8

    :pswitch_d
    const-string v2, "0044"

    goto :goto_8

    :pswitch_e
    const-string v2, "0043"

    goto :goto_8

    :pswitch_f
    const-string v2, "0042"

    :goto_8
    move-object v5, v2

    :goto_9
    const/4 v2, 0x2

    invoke-static {p0, v5, v4, v3, v2}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->O(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;Ljava/lang/String;ILjava/lang/String;I)V

    goto/16 :goto_3

    :cond_e
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
    .end packed-switch
.end method
