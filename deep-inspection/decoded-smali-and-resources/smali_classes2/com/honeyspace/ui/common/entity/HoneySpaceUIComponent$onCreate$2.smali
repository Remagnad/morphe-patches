.class final Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent$onCreate$2;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;->onCreate()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/k;",
        "Lum/e;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent$onCreate$2;->this$0:Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p2, Landroid/view/View;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent$onCreate$2;->invoke(Ljava/lang/Object;Landroid/view/View;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final invoke(Ljava/lang/Object;Landroid/view/View;)V
    .locals 7

    const-string v0, "view"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    sget-object v1, Lcom/honeyspace/ui/common/util/PackageUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/PackageUtils;

    .line 3
    iget-object v0, p0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent$onCreate$2;->this$0:Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;->getOmcOperator()Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator;

    move-result-object v3

    .line 4
    iget-object v0, p0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent$onCreate$2;->this$0:Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;->getAutoInstallsLayout()Lcom/honeyspace/ui/common/pai/AutoInstallsLayout;

    move-result-object v4

    .line 5
    iget-object v0, p0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent$onCreate$2;->this$0:Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;->getRestoredAppLauncher()Lcom/honeyspace/ui/common/bnr/RestoredAppLauncher;

    move-result-object v5

    .line 6
    iget-object v0, p0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent$onCreate$2;->this$0:Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;

    invoke-virtual {p2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;->getActivity(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object v6

    move-object v2, p1

    .line 7
    invoke-virtual/range {v1 .. v6}, Lcom/honeyspace/ui/common/util/PackageUtils;->makeLaunchIntent(Ljava/lang/Object;Lcom/honeyspace/common/omc/OpenMarketCustomizationOperator;Lcom/honeyspace/ui/common/pai/AutoInstallsLayout;Lcom/honeyspace/ui/common/bnr/RestoredAppLauncher;Landroid/app/Activity;)Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 8
    iget-object p0, p0, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent$onCreate$2;->this$0:Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;

    .line 9
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;->getDvfsManager()Lcom/honeyspace/common/boost/DvfsManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/honeyspace/common/boost/DvfsManager;->boostAppLaunch(Landroid/content/Intent;)V

    .line 10
    instance-of v1, p1, Lcom/honeyspace/sdk/source/entity/AppItem;

    if-eqz v1, :cond_2

    .line 11
    sget-object v1, Lcom/honeyspace/sdk/source/entity/IconState;->Companion:Lcom/honeyspace/sdk/source/entity/IconState$Companion;

    check-cast p1, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getIconState()Landroidx/lifecycle/MutableLiveData;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/source/entity/IconState;

    invoke-virtual {v1, v2}, Lcom/honeyspace/sdk/source/entity/IconState$Companion;->isPromisedState(Lcom/honeyspace/sdk/source/entity/IconState;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/high16 p0, 0x10000000

    .line 12
    invoke-virtual {v0, p0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 13
    invoke-virtual {p2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 14
    :cond_0
    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getIconState()Landroidx/lifecycle/MutableLiveData;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v1

    sget-object v2, Lcom/honeyspace/sdk/source/entity/IconState;->SD_CARD_UNMOUNTED:Lcom/honeyspace/sdk/source/entity/IconState;

    if-ne v1, v2, :cond_1

    .line 15
    invoke-virtual {p2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    const-string p2, "view.context"

    invoke-static {p1, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0, p1}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;->access$showAppLauncherFailedToastFromSdUnmount(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;Landroid/content/Context;)V

    goto :goto_0

    .line 16
    :cond_1
    sget-object v1, Lcom/honeyspace/common/performance/JankWrapper;->INSTANCE:Lcom/honeyspace/common/performance/JankWrapper;

    invoke-virtual {v1}, Lcom/honeyspace/common/performance/JankWrapper;->getCurrentCuj()Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    move-result-object v1

    sget-object v2, Lcom/honeyspace/common/performance/JankWrapper$CUJ;->APP_LAUNCH_FROM_ICON:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    if-eq v1, v2, :cond_3

    .line 17
    invoke-static {p0, p1, p2, v0}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;->access$startAppShellTransition(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;Lcom/honeyspace/sdk/source/entity/AppItem;Landroid/view/View;Landroid/content/Intent;)V

    goto :goto_0

    .line 18
    :cond_2
    instance-of v1, p1, Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    if-eqz v1, :cond_3

    check-cast p1, Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    invoke-static {p0, p1, p2, v0}, Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;->access$startShortcut(Lcom/honeyspace/ui/common/entity/HoneySpaceUIComponent;Lcom/honeyspace/sdk/source/entity/ShortcutItem;Landroid/view/View;Landroid/content/Intent;)V

    :cond_3
    :goto_0
    return-void
.end method
