.class public final synthetic Lcom/honeyspace/search/plugin/honeyboard/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;

.field public final synthetic i:Ljava/lang/Object;

.field public final synthetic j:I

.field public final synthetic k:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Lcom/honeyspace/common/log/LogTag;Landroid/view/View;ILjava/lang/Object;I)V
    .locals 0

    .line 1
    iput p5, p0, Lcom/honeyspace/search/plugin/honeyboard/a;->e:I

    iput-object p1, p0, Lcom/honeyspace/search/plugin/honeyboard/a;->h:Ljava/lang/Object;

    iput-object p2, p0, Lcom/honeyspace/search/plugin/honeyboard/a;->i:Ljava/lang/Object;

    iput p3, p0, Lcom/honeyspace/search/plugin/honeyboard/a;->j:I

    iput-object p4, p0, Lcom/honeyspace/search/plugin/honeyboard/a;->k:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;Lcom/honeyspace/search/plugin/honeyboard/BeeContent;Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter;II)V
    .locals 0

    .line 2
    iput p5, p0, Lcom/honeyspace/search/plugin/honeyboard/a;->e:I

    iput-object p1, p0, Lcom/honeyspace/search/plugin/honeyboard/a;->h:Ljava/lang/Object;

    iput-object p2, p0, Lcom/honeyspace/search/plugin/honeyboard/a;->i:Ljava/lang/Object;

    iput-object p3, p0, Lcom/honeyspace/search/plugin/honeyboard/a;->k:Ljava/lang/Object;

    iput p4, p0, Lcom/honeyspace/search/plugin/honeyboard/a;->j:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lqd/a;ILod/a;Landroid/view/View;)V
    .locals 1

    .line 3
    const/4 v0, 0x6

    iput v0, p0, Lcom/honeyspace/search/plugin/honeyboard/a;->e:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/search/plugin/honeyboard/a;->h:Ljava/lang/Object;

    iput p2, p0, Lcom/honeyspace/search/plugin/honeyboard/a;->j:I

    iput-object p3, p0, Lcom/honeyspace/search/plugin/honeyboard/a;->i:Ljava/lang/Object;

    iput-object p4, p0, Lcom/honeyspace/search/plugin/honeyboard/a;->k:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget v2, v0, Lcom/honeyspace/search/plugin/honeyboard/a;->e:I

    const-string v3, "context"

    const-string v4, "item"

    const/4 v5, 0x1

    const-string v6, "$this_apply"

    const/4 v7, 0x0

    const-string v8, "this$0"

    iget v9, v0, Lcom/honeyspace/search/plugin/honeyboard/a;->j:I

    iget-object v10, v0, Lcom/honeyspace/search/plugin/honeyboard/a;->k:Ljava/lang/Object;

    iget-object v11, v0, Lcom/honeyspace/search/plugin/honeyboard/a;->i:Ljava/lang/Object;

    iget-object v0, v0, Lcom/honeyspace/search/plugin/honeyboard/a;->h:Ljava/lang/Object;

    packed-switch v2, :pswitch_data_0

    goto/16 :goto_2

    :pswitch_0
    check-cast v0, Lnb/f;

    check-cast v11, Landroid/view/View;

    check-cast v10, Llb/a;

    invoke-static {v0, v8}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v11, v6}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v2, v0, Lnb/f;->k:Landroidx/lifecycle/LiveData;

    invoke-virtual {v2}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v2

    sget-object v6, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v2, v6}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    check-cast v11, Lcom/honeyspace/common/log/LogTag;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Now loading. skip click event "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v11, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    invoke-virtual {v1, v5}, Landroid/view/View;->performHapticFeedback(I)Z

    iget-object v2, v0, Lnb/f;->l:Lnb/h;

    iget-object v2, v2, Lnb/h;->a:Ln8/b;

    invoke-static {v10, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2, v1, v10}, Ln8/b;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v1, v0, Lnb/f;->q:Lmm/j;

    invoke-virtual {v1}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v1

    move-object v12, v1

    check-cast v12, Lcom/honeyspace/common/log/SALogging;

    check-cast v11, Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {v11}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v13

    invoke-static {v13, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v14, "900"

    iget-object v15, v10, Llb/a;->e:Lcom/honeyspace/sdk/source/entity/IconItem;

    const-string v16, "Recents"

    iget-object v0, v0, Landroidx/recyclerview/widget/w0;->e:Landroidx/recyclerview/widget/g;

    iget-object v0, v0, Landroidx/recyclerview/widget/g;->f:Ljava/util/List;

    invoke-interface {v0, v10}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v0

    add-int/2addr v0, v5

    const-string v1, "R"

    invoke-static {v1, v0}, Landroid/support/v4/media/e;->l(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v17

    invoke-virtual/range {v12 .. v17}, Lcom/honeyspace/common/log/SALogging;->loggingForLaunchingTaskbarIcon(Landroid/content/Context;Ljava/lang/String;Lcom/honeyspace/sdk/source/entity/BaseItem;Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void

    :pswitch_1
    check-cast v0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderPalette;

    check-cast v11, Landroid/view/View;

    check-cast v10, Lhb/i0;

    sget v1, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderPalette;->j:I

    invoke-static {v0, v8}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "$button"

    invoke-static {v11, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "$viewModel"

    invoke-static {v10, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v1, 0x5

    if-ne v9, v1, :cond_1

    invoke-virtual {v0, v11, v10}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderPalette;->f(Landroid/view/View;Lhb/i0;)V

    goto :goto_1

    :cond_1
    invoke-virtual {v0, v11, v9, v10, v7}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderPalette;->d(Landroid/view/View;ILhb/i0;Z)V

    :goto_1
    return-void

    :pswitch_2
    check-cast v0, Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;

    check-cast v11, Lcom/honeyspace/search/plugin/honeyboard/BeeContent;

    check-cast v10, Lcom/honeyspace/search/plugin/honeyboard/NetflixPluginHoneyBoardAdapter;

    invoke-static {v0, v11, v10, v9, v1}, Lcom/honeyspace/search/plugin/honeyboard/NetflixPluginHoneyBoardAdapter;->b(Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;Lcom/honeyspace/search/plugin/honeyboard/BeeContent;Lcom/honeyspace/search/plugin/honeyboard/NetflixPluginHoneyBoardAdapter;ILandroid/view/View;)V

    return-void

    :pswitch_3
    check-cast v0, Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;

    check-cast v11, Lcom/honeyspace/search/plugin/honeyboard/BeeContent;

    check-cast v10, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyboardAdapter;

    invoke-static {v0, v11, v10, v9, v1}, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyboardAdapter;->b(Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;Lcom/honeyspace/search/plugin/honeyboard/BeeContent;Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyboardAdapter;ILandroid/view/View;)V

    return-void

    :pswitch_4
    check-cast v0, Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;

    check-cast v11, Lcom/honeyspace/search/plugin/honeyboard/BeeContent;

    check-cast v10, Lcom/honeyspace/search/plugin/honeyboard/GalleryPluginHoneyBoardAdapter;

    invoke-static {v0, v11, v10, v9, v1}, Lcom/honeyspace/search/plugin/honeyboard/GalleryPluginHoneyBoardAdapter;->b(Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;Lcom/honeyspace/search/plugin/honeyboard/BeeContent;Lcom/honeyspace/search/plugin/honeyboard/GalleryPluginHoneyBoardAdapter;ILandroid/view/View;)V

    return-void

    :pswitch_5
    check-cast v0, Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;

    check-cast v11, Lcom/honeyspace/search/plugin/honeyboard/BeeContent;

    check-cast v10, Lcom/honeyspace/search/plugin/honeyboard/ContactsPluginHoneyBoardAdapter;

    invoke-static {v0, v11, v10, v9, v1}, Lcom/honeyspace/search/plugin/honeyboard/ContactsPluginHoneyBoardAdapter;->b(Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;Lcom/honeyspace/search/plugin/honeyboard/BeeContent;Lcom/honeyspace/search/plugin/honeyboard/ContactsPluginHoneyBoardAdapter;ILandroid/view/View;)V

    return-void

    :goto_2
    check-cast v0, Lqd/a;

    check-cast v11, Lod/a;

    check-cast v10, Landroid/view/View;

    invoke-static {v0, v8}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "$suggestedAppsItem"

    invoke-static {v11, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v10, v6}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "suggestedAppsItem click : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, v0, Lqd/a;->h:Lcom/honeyspace/ui/honeypots/suggestedapps/viewmodel/SuggestedAppsViewModel;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v1, v11, Lod/a;->a:Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-static {v1, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-boolean v2, v0, Lcom/honeyspace/ui/honeypots/suggestedapps/viewmodel/SuggestedAppsViewModel;->y:Z

    if-eqz v2, :cond_2

    const-string v1, "launch blocked"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_4

    :cond_2
    sget-object v12, Lcom/honeyspace/ui/common/util/PackageUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/PackageUtils;

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x1e

    const/16 v19, 0x0

    move-object v13, v1

    invoke-static/range {v12 .. v19}, Lcom/honeyspace/ui/common/util/PackageUtils;->makeLaunchIntent$default(Lcom/honeyspace/ui/common/util/PackageUtils;Ljava/lang/Object;Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator;Lcom/honeyspace/ui/common/pai/AutoInstallsLayout;Lcom/honeyspace/ui/common/bnr/RestoredAppLauncher;Landroid/app/Activity;ILjava/lang/Object;)Landroid/content/Intent;

    move-result-object v2

    if-eqz v2, :cond_5

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v4

    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v4

    new-instance v6, Landroid/content/ComponentName;

    const-string v8, "com.samsung.android.bixby.agent"

    const-string v9, "com.samsung.android.bixby.assistanthome.AssistantHomeLauncherActivity"

    invoke-direct {v6, v8, v9}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v4, v6}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    xor-int/2addr v4, v5

    if-eqz v4, :cond_3

    const/16 v4, 0x4000

    invoke-virtual {v2, v4}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    :cond_3
    new-instance v4, Lcom/honeyspace/sdk/transition/ShellTransition$Info;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getId()I

    move-result v6

    invoke-direct {v4, v6}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;-><init>(I)V

    sget-object v6, Lcom/honeyspace/sdk/transition/ShellTransition$Type;->SUGGESTED_APP_LAUNCH:Lcom/honeyspace/sdk/transition/ShellTransition$Type;

    invoke-virtual {v4, v6}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->setType(Lcom/honeyspace/sdk/transition/ShellTransition$Type;)Lcom/honeyspace/sdk/transition/ShellTransition$Info;

    move-result-object v4

    invoke-virtual {v4, v10}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->setTargetView(Landroid/view/View;)Lcom/honeyspace/sdk/transition/ShellTransition$Info;

    move-result-object v4

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getIcon()Landroidx/lifecycle/MutableLiveData;

    move-result-object v6

    invoke-virtual {v6}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v4, v6}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->setIcon(Landroid/graphics/drawable/Drawable;)Lcom/honeyspace/sdk/transition/ShellTransition$Info;

    move-result-object v4

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getStyle()Landroidx/lifecycle/MutableLiveData;

    move-result-object v6

    invoke-virtual {v6}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/honeyspace/sdk/source/entity/IconStyle;

    if-eqz v6, :cond_4

    invoke-virtual {v6}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconSize()I

    move-result v6

    goto :goto_3

    :cond_4
    move v6, v7

    :goto_3
    invoke-virtual {v4, v6}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->setIconSize(I)Lcom/honeyspace/sdk/transition/ShellTransition$Info;

    move-result-object v4

    invoke-virtual {v4, v2}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->setIntent(Landroid/content/Intent;)Lcom/honeyspace/sdk/transition/ShellTransition$Info;

    move-result-object v2

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v4

    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->setUser(Landroid/os/UserHandle;)Lcom/honeyspace/sdk/transition/ShellTransition$Info;

    move-result-object v2

    iget-object v4, v0, Lcom/honeyspace/ui/honeypots/suggestedapps/viewmodel/SuggestedAppsViewModel;->i:Lcom/honeyspace/sdk/HoneySystemController;

    invoke-interface {v4, v2}, Lcom/honeyspace/sdk/HoneySystemController;->startShellTransition(Lcom/honeyspace/sdk/transition/ShellTransition$Info;)V

    :cond_5
    iget-object v2, v0, Lcom/honeyspace/ui/honeypots/suggestedapps/viewmodel/SuggestedAppsViewModel;->j:Lcom/honeyspace/sdk/HoneyScreenManager;

    sget-object v4, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    invoke-interface {v2, v4}, Lcom/honeyspace/sdk/HoneyScreenManager;->gotoScreen(Lcom/honeyspace/sdk/HoneyState;)V

    invoke-static {v0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v8

    const/4 v9, 0x0

    const/4 v10, 0x0

    new-instance v11, Lrd/d;

    const/4 v2, 0x0

    invoke-direct {v11, v0, v1, v2}, Lrd/d;-><init>(Lcom/honeyspace/ui/honeypots/suggestedapps/viewmodel/SuggestedAppsViewModel;Lcom/honeyspace/sdk/source/entity/AppItem;Lkotlin/coroutines/Continuation;)V

    const/4 v12, 0x3

    const/4 v13, 0x0

    invoke-static/range {v8 .. v13}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    new-array v2, v5, [Ljava/lang/Object;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v2, v7

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/suggestedapps/viewmodel/SuggestedAppsViewModel;->e:Landroid/content/Context;

    invoke-static {v0, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Ltf/d;

    invoke-direct {v1, v0}, Ltf/d;-><init>(Landroid/content/Context;)V

    new-instance v0, Ltf/a;

    invoke-direct {v0}, Ltf/a;-><init>()V

    const-string v3, "Launch suggested app"

    iput-object v3, v0, Ltf/a;->a:Ljava/lang/String;

    iput-object v2, v0, Ltf/a;->b:[Ljava/lang/Object;

    invoke-static {v1, v0}, Ltf/d;->a(Ltf/d;Ltf/a;)V

    :goto_4
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
