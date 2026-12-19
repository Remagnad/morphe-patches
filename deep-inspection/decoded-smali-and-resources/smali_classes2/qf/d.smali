.class public final Lqf/d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/sdk/Honey;
.implements Lcom/honeyspace/common/log/LogTag;
.implements Lcom/honeyspace/sdk/ItemSearchable;
.implements Lcom/honeyspace/ui/common/util/BadgeInfoUpdater$BadgeUpdateCallback;


# instance fields
.field public badgeInfoUpdater:Lcom/honeyspace/ui/common/util/BadgeInfoUpdater;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public final e:Landroid/content/Context;

.field public final h:Ljava/lang/String;

.field public honeyData:Lcom/honeyspace/sdk/HoneyData;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public honeyInfo:Lcom/honeyspace/sdk/HoneyInfo;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public i:Landroid/view/View;

.field public j:Ljava/lang/String;

.field public k:Lrf/a;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lqf/d;->e:Landroid/content/Context;

    const-string p1, "IconHoney"

    iput-object p1, p0, Lqf/d;->h:Ljava/lang/String;

    return-void
.end method

.method public static final a(Lqf/d;)V
    .locals 10

    const-string v0, "sendActiveLaunchBroadcast "

    iget-object v1, p0, Lqf/d;->k:Lrf/a;

    if-eqz v1, :cond_8

    invoke-virtual {v1}, Lrf/a;->c()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v1

    if-eqz v1, :cond_8

    instance-of v2, v1, Lcom/honeyspace/sdk/source/entity/AppItem;

    if-eqz v2, :cond_0

    move-object v2, v1

    check-cast v2, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v2

    goto :goto_0

    :cond_0
    instance-of v2, v1, Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    if-eqz v2, :cond_1

    move-object v2, v1

    check-cast v2, Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->getIntent()Landroid/content/Intent;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v3

    if-eqz v3, :cond_1

    new-instance v4, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->getUser()Landroid/os/UserHandle;

    move-result-object v2

    invoke-direct {v4, v3, v2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;-><init>(Landroid/content/ComponentName;Landroid/os/UserHandle;)V

    move-object v2, v4

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    if-eqz v2, :cond_8

    sget-object v3, Lcom/honeyspace/sdk/UserHandleWrapper;->INSTANCE:Lcom/honeyspace/sdk/UserHandleWrapper;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/UserHandleWrapper;->getMyUserId()I

    move-result v3

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-nez v3, :cond_2

    move v3, v4

    goto :goto_1

    :cond_2
    move v3, v5

    :goto_1
    if-eqz v3, :cond_3

    sget-object v3, Lcom/honeyspace/common/utils/PersonUtils;->INSTANCE:Lcom/honeyspace/common/utils/PersonUtils;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object v6

    invoke-virtual {v3, v6}, Lcom/honeyspace/common/utils/PersonUtils;->isWorkspaceUserId(Landroid/os/UserHandle;)Z

    move-result v3

    if-eqz v3, :cond_3

    move v3, v4

    goto :goto_2

    :cond_3
    move v3, v5

    :goto_2
    iget-object v6, p0, Lqf/d;->e:Landroid/content/Context;

    if-eqz v3, :cond_6

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object v7

    const-class v8, Landroid/os/UserManager;

    invoke-virtual {v6, v8}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/os/UserManager;

    invoke-virtual {v8, v7}, Landroid/os/UserManager;->isUserUnlocked(Landroid/os/UserHandle;)Z

    move-result v9

    if-eqz v9, :cond_5

    invoke-virtual {v8, v7}, Landroid/os/UserManager;->isQuietModeEnabled(Landroid/os/UserHandle;)Z

    move-result v7

    if-eqz v7, :cond_4

    goto :goto_3

    :cond_4
    move v4, v5

    :cond_5
    :goto_3
    if-eqz v4, :cond_6

    const-string v0, "sendActiveLaunchBroadcast : WorkspaceUser but user locked"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_5

    :cond_6
    new-instance v4, Landroid/content/Intent;

    invoke-direct {v4}, Landroid/content/Intent;-><init>()V

    const-string v5, "package_name"

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v5, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    if-eqz v3, :cond_7

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object v2

    invoke-virtual {v2}, Landroid/os/UserHandle;->semGetIdentifier()I

    move-result v2

    const-string v3, "userid"

    invoke-virtual {v4, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v2, "com.samsung.DO_ACTIVE_LAUNCH_FOR_KNOX_LAUNCHER"

    invoke-virtual {v4, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    goto :goto_4

    :cond_7
    const-string v2, "com.samsung.DO_ACTIVE_LAUNCH"

    invoke-virtual {v4, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    :goto_4
    :try_start_0
    invoke-interface {v1}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const-string v0, "android.permission.START_ANY_ACTIVITY"

    invoke-virtual {v6, v4, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_5

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Error while sending broadcast : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_8
    :goto_5
    return-void
.end method


# virtual methods
.method public final announceForShow()V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/Honey$DefaultImpls;->announceForShow(Lcom/honeyspace/sdk/Honey;)V

    return-void
.end method

.method public final b()Lcom/honeyspace/sdk/HoneyInfo;
    .locals 0

    iget-object p0, p0, Lqf/d;->honeyInfo:Lcom/honeyspace/sdk/HoneyInfo;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "honeyInfo"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final c(Lcom/honeyspace/sdk/source/entity/IconItem;)V
    .locals 2

    instance-of v0, p1, Lcom/honeyspace/sdk/source/entity/AppItem;

    if-eqz v0, :cond_1

    sget-object v0, Lcom/honeyspace/ui/common/iconview/AppShortcutBadgeCreator;->INSTANCE:Lcom/honeyspace/ui/common/iconview/AppShortcutBadgeCreator;

    move-object v1, p1

    check-cast v1, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v1

    iget-object p0, p0, Lqf/d;->e:Landroid/content/Context;

    invoke-virtual {v0, p0, v1}, Lcom/honeyspace/ui/common/iconview/AppShortcutBadgeCreator;->create(Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/ComponentKey;)Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-interface {p1}, Lcom/honeyspace/sdk/source/entity/IconItem;->getIcon()Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/Drawable;

    invoke-interface {p1}, Lcom/honeyspace/sdk/source/entity/IconItem;->getStyle()Landroidx/lifecycle/MutableLiveData;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/source/entity/IconStyle;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconSize()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-eqz v0, :cond_1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Lcom/honeyspace/sdk/source/entity/IconItem;->getIcon()Landroidx/lifecycle/MutableLiveData;

    move-result-object p1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;->get(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroidx/lifecycle/MutableLiveData;->postValue(Ljava/lang/Object;)V

    :cond_1
    return-void
.end method

.method public final changeState(Lcom/honeyspace/sdk/HoneyState;F)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/honeyspace/sdk/Honey$DefaultImpls;->changeState(Lcom/honeyspace/sdk/Honey;Lcom/honeyspace/sdk/HoneyState;F)V

    return-void
.end method

.method public final clear()V
    .locals 8

    iget-object v0, p0, Lqf/d;->k:Lrf/a;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, v0, Lrf/a;->h:Lcom/honeyspace/sdk/source/entity/IconItem;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/entity/IconItem;->getSupplier()Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v0, v1}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    :goto_1
    new-instance v0, Lcom/honeyspace/sdk/HoneyInfo;

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual {p0}, Lqf/d;->b()Lcom/honeyspace/sdk/HoneyInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/sdk/HoneyInfo;->getType()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x3

    const/4 v7, 0x0

    move-object v2, v0

    invoke-direct/range {v2 .. v7}, Lcom/honeyspace/sdk/HoneyInfo;-><init>(Lcom/honeyspace/sdk/Honey;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/f;)V

    iput-object v0, p0, Lqf/d;->honeyInfo:Lcom/honeyspace/sdk/HoneyInfo;

    iget-object p0, p0, Lqf/d;->i:Landroid/view/View;

    if-eqz p0, :cond_2

    invoke-static {p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->removeFromParent(Landroid/view/View;)V

    :cond_2
    return-void
.end method

.method public final doOnStateChangeEnd(Lcom/honeyspace/sdk/HoneyState;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/honeyspace/sdk/Honey$DefaultImpls;->doOnStateChangeEnd(Lcom/honeyspace/sdk/Honey;Lcom/honeyspace/sdk/HoneyState;)V

    return-void
.end method

.method public final doOnStateChangeStart(Lcom/honeyspace/sdk/HoneyState;JZ)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/honeyspace/sdk/Honey$DefaultImpls;->doOnStateChangeStart(Lcom/honeyspace/sdk/Honey;Lcom/honeyspace/sdk/HoneyState;JZ)V

    return-void
.end method

.method public final findCloseTarget(Lcom/honeyspace/sdk/transition/CloseTarget$Key;Z)Lcom/honeyspace/sdk/transition/CloseTarget$Value;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/honeyspace/sdk/Honey$DefaultImpls;->findCloseTarget(Lcom/honeyspace/sdk/Honey;Lcom/honeyspace/sdk/transition/CloseTarget$Key;Z)Lcom/honeyspace/sdk/transition/CloseTarget$Value;

    move-result-object p0

    return-object p0
.end method

.method public final getData()Lcom/honeyspace/sdk/HoneyData;
    .locals 0

    iget-object p0, p0, Lqf/d;->honeyData:Lcom/honeyspace/sdk/HoneyData;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "honeyData"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getDrawingFinishingState()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/Honey$DefaultImpls;->getDrawingFinishingState(Lcom/honeyspace/sdk/Honey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    return-object p0
.end method

.method public final getParent()Lcom/honeyspace/sdk/Honey;
    .locals 0

    invoke-virtual {p0}, Lqf/d;->b()Lcom/honeyspace/sdk/HoneyInfo;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/sdk/HoneyInfo;->getParentHoney()Lcom/honeyspace/sdk/Honey;

    move-result-object p0

    return-object p0
.end method

.method public final getRoot()Lcom/honeyspace/sdk/Honey;
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/Honey$DefaultImpls;->getRoot(Lcom/honeyspace/sdk/Honey;)Lcom/honeyspace/sdk/Honey;

    move-result-object p0

    return-object p0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lqf/d;->h:Ljava/lang/String;

    return-object p0
.end method

.method public final getTargetItemSupplier(Ljava/util/List;Lcom/honeyspace/sdk/transition/CloseTarget$Key;Ljava/util/List;)Lcom/honeyspace/sdk/source/entity/ModelItemSupplier;
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/honeyspace/sdk/Honey$DefaultImpls;->getTargetItemSupplier(Lcom/honeyspace/sdk/Honey;Ljava/util/List;Lcom/honeyspace/sdk/transition/CloseTarget$Key;Ljava/util/List;)Lcom/honeyspace/sdk/source/entity/ModelItemSupplier;

    move-result-object p0

    return-object p0
.end method

.method public final getType()Ljava/lang/String;
    .locals 0

    sget-object p0, Lcom/honeyspace/sdk/HoneyType;->APPICON:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {p0}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final getView()Landroid/view/View;
    .locals 6

    iget-object v0, p0, Lqf/d;->i:Landroid/view/View;

    if-nez v0, :cond_9

    iget-object v0, p0, Lqf/d;->e:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0d008e

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    sget v4, Lrf/a;->i:I

    invoke-static {}, Landroidx/databinding/DataBindingUtil;->getDefaultComponent()Landroidx/databinding/DataBindingComponent;

    move-result-object v4

    invoke-static {v4, v0, v1}, Landroidx/databinding/ViewDataBinding;->bind(Ljava/lang/Object;Landroid/view/View;I)Landroidx/databinding/ViewDataBinding;

    move-result-object v1

    check-cast v1, Lrf/a;

    iget-object v4, p0, Lqf/d;->honeyData:Lcom/honeyspace/sdk/HoneyData;

    if-eqz v4, :cond_8

    invoke-virtual {v4}, Lcom/honeyspace/sdk/HoneyData;->getData()Ljava/util/List;

    move-result-object v4

    if-eqz v4, :cond_4

    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    const-string v5, "null cannot be cast to non-null type kotlin.String"

    invoke-static {v3, v5}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Ljava/lang/String;

    iput-object v3, p0, Lqf/d;->j:Ljava/lang/String;

    const/4 v3, 0x1

    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    instance-of v4, v3, Lcom/honeyspace/sdk/source/entity/IconItem;

    if-eqz v4, :cond_0

    check-cast v3, Lcom/honeyspace/sdk/source/entity/IconItem;

    goto :goto_0

    :cond_0
    move-object v3, v2

    :goto_0
    if-eqz v3, :cond_2

    invoke-interface {v3}, Lcom/honeyspace/sdk/source/entity/IconItem;->getBadgeType()Landroidx/lifecycle/MutableLiveData;

    move-result-object v4

    iget-object v5, p0, Lqf/d;->badgeInfoUpdater:Lcom/honeyspace/ui/common/util/BadgeInfoUpdater;

    if-eqz v5, :cond_1

    invoke-virtual {v5}, Lcom/honeyspace/ui/common/util/BadgeInfoUpdater;->getBadgeType()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v5

    invoke-interface {v5}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    invoke-virtual {p0, v3}, Lqf/d;->c(Lcom/honeyspace/sdk/source/entity/IconItem;)V

    invoke-virtual {v1, v3}, Lrf/a;->d(Lcom/honeyspace/sdk/source/entity/IconItem;)V

    goto :goto_1

    :cond_1
    const-string p0, "badgeInfoUpdater"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_2
    :goto_1
    invoke-virtual {p0}, Lqf/d;->b()Lcom/honeyspace/sdk/HoneyInfo;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/sdk/HoneyInfo;->getParentHoney()Lcom/honeyspace/sdk/Honey;

    move-result-object v3

    instance-of v4, v3, Lcom/honeyspace/ui/common/entity/HoneyUIComponent;

    if-eqz v4, :cond_3

    check-cast v3, Lcom/honeyspace/ui/common/entity/HoneyUIComponent;

    goto :goto_2

    :cond_3
    move-object v3, v2

    :goto_2
    invoke-virtual {v1, v3}, Landroidx/databinding/ViewDataBinding;->setLifecycleOwner(Landroidx/lifecycle/LifecycleOwner;)V

    :cond_4
    invoke-virtual {p0}, Lqf/d;->b()Lcom/honeyspace/sdk/HoneyInfo;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/sdk/HoneyInfo;->getParentHoney()Lcom/honeyspace/sdk/Honey;

    move-result-object v3

    if-eqz v3, :cond_6

    invoke-virtual {p0}, Lqf/d;->b()Lcom/honeyspace/sdk/HoneyInfo;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/sdk/HoneyInfo;->getParentHoney()Lcom/honeyspace/sdk/Honey;

    move-result-object v3

    if-eqz v3, :cond_5

    invoke-interface {v3}, Lcom/honeyspace/sdk/Honey;->getType()Ljava/lang/String;

    move-result-object v2

    :cond_5
    sget-object v3, Lcom/honeyspace/sdk/HoneyType;->VERTICAL_APPLIST:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_7

    :cond_6
    iget-object v2, v1, Lrf/a;->e:Lcom/honeyspace/ui/common/iconview/IconView;

    new-instance v3, Lqf/c;

    invoke-direct {v3, p0}, Lqf/c;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v2, v3}, Lcom/honeyspace/ui/common/iconview/IconView;->setOnTouchDownCallback(Lum/a;)V

    :cond_7
    iput-object v1, p0, Lqf/d;->k:Lrf/a;

    iput-object v0, p0, Lqf/d;->i:Landroid/view/View;

    goto :goto_3

    :cond_8
    const-string p0, "honeyData"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_9
    :goto_3
    iget-object p0, p0, Lqf/d;->i:Landroid/view/View;

    if-eqz p0, :cond_a

    return-object p0

    :cond_a
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "RootView is not created"

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final isRunningDrawingMonitor()Z
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/Honey$DefaultImpls;->isRunningDrawingMonitor(Lcom/honeyspace/sdk/Honey;)Z

    move-result p0

    return p0
.end method

.method public final locateApp(Lcom/honeyspace/sdk/source/entity/IconItem;)V
    .locals 0

    iget-object p0, p0, Lqf/d;->i:Landroid/view/View;

    const-string p1, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.IconView"

    invoke-static {p0, p1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lcom/honeyspace/ui/common/iconview/IconView;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/iconview/IconView;->startBounceAnimation(Z)V

    return-void
.end method

.method public final notifyOnShown()V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/Honey$DefaultImpls;->notifyOnShown(Lcom/honeyspace/sdk/Honey;)V

    return-void
.end method

.method public final onCreate()V
    .locals 4

    invoke-static {p0}, Lcom/honeyspace/sdk/Honey$DefaultImpls;->onCreate(Lcom/honeyspace/sdk/Honey;)V

    iget-object v0, p0, Lqf/d;->k:Lrf/a;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {p0}, Lqf/d;->b()Lcom/honeyspace/sdk/HoneyInfo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/sdk/HoneyInfo;->getParentHoney()Lcom/honeyspace/sdk/Honey;

    move-result-object v2

    instance-of v3, v2, Lcom/honeyspace/ui/common/entity/HoneyUIComponent;

    if-eqz v3, :cond_1

    check-cast v2, Lcom/honeyspace/ui/common/entity/HoneyUIComponent;

    goto :goto_0

    :cond_1
    move-object v2, v1

    :goto_0
    invoke-virtual {v0, v2}, Landroidx/databinding/ViewDataBinding;->setLifecycleOwner(Landroidx/lifecycle/LifecycleOwner;)V

    :goto_1
    iget-object v0, p0, Lqf/d;->badgeInfoUpdater:Lcom/honeyspace/ui/common/util/BadgeInfoUpdater;

    if-eqz v0, :cond_2

    invoke-virtual {v0, p0}, Lcom/honeyspace/ui/common/util/BadgeInfoUpdater;->registerListener(Lcom/honeyspace/ui/common/util/BadgeInfoUpdater$BadgeUpdateCallback;)V

    return-void

    :cond_2
    const-string p0, "badgeInfoUpdater"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method public final onDataChanged(Lum/a;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/honeyspace/sdk/Honey$DefaultImpls;->onDataChanged(Lcom/honeyspace/sdk/Honey;Lum/a;)V

    return-void
.end method

.method public final onDestroy()V
    .locals 4

    invoke-static {p0}, Lcom/honeyspace/sdk/Honey$DefaultImpls;->onDestroy(Lcom/honeyspace/sdk/Honey;)V

    iget-object v0, p0, Lqf/d;->k:Lrf/a;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0, v1}, Landroidx/databinding/ViewDataBinding;->setLifecycleOwner(Landroidx/lifecycle/LifecycleOwner;)V

    :goto_0
    sget-object v0, Lcom/honeyspace/ui/common/trace/TraceUtils;->INSTANCE:Lcom/honeyspace/ui/common/trace/TraceUtils;

    new-instance v2, Lgf/a;

    const/16 v3, 0x8

    invoke-direct {v2, v3, p0}, Lgf/a;-><init>(ILjava/lang/Object;)V

    const-string v3, "IconHoney removeFromParent"

    invoke-virtual {v0, v3, v2}, Lcom/honeyspace/ui/common/trace/TraceUtils;->setTag(Ljava/lang/String;Lum/a;)Ljava/lang/Object;

    iget-object v0, p0, Lqf/d;->badgeInfoUpdater:Lcom/honeyspace/ui/common/util/BadgeInfoUpdater;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p0}, Lcom/honeyspace/ui/common/util/BadgeInfoUpdater;->unregisterListener(Lcom/honeyspace/ui/common/util/BadgeInfoUpdater$BadgeUpdateCallback;)V

    return-void

    :cond_1
    const-string p0, "badgeInfoUpdater"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method public final onUiModeUpdated()V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/Honey$DefaultImpls;->onUiModeUpdated(Lcom/honeyspace/sdk/Honey;)V

    return-void
.end method

.method public final onUpdateBadge(Lcom/honeyspace/sdk/source/BadgeType;)V
    .locals 2

    const-string v0, "type"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lqf/d;->honeyData:Lcom/honeyspace/sdk/HoneyData;

    const/4 v0, 0x0

    if-eqz p0, :cond_4

    invoke-virtual {p0}, Lcom/honeyspace/sdk/HoneyData;->getData()Ljava/util/List;

    move-result-object p0

    if-eqz p0, :cond_3

    const/4 v1, 0x1

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    instance-of v1, p0, Lcom/honeyspace/sdk/source/entity/IconItem;

    if-eqz v1, :cond_0

    check-cast p0, Lcom/honeyspace/sdk/source/entity/IconItem;

    goto :goto_0

    :cond_0
    move-object p0, v0

    :goto_0
    if-eqz p0, :cond_1

    invoke-interface {p0}, Lcom/honeyspace/sdk/source/entity/IconItem;->getBadgeType()Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    :cond_1
    if-nez v0, :cond_2

    goto :goto_1

    :cond_2
    invoke-virtual {v0, p1}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    :cond_3
    :goto_1
    return-void

    :cond_4
    const-string p0, "honeyData"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0
.end method

.method public final onUpdateWindowBounds()V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/Honey$DefaultImpls;->onUpdateWindowBounds(Lcom/honeyspace/sdk/Honey;)V

    return-void
.end method

.method public final reapplyIconUI(Lcom/honeyspace/sdk/source/entity/IconStyle;)V
    .locals 0

    const-string p0, "oriStyle"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public final reapplyUI()V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/Honey$DefaultImpls;->reapplyUI(Lcom/honeyspace/sdk/Honey;)V

    return-void
.end method

.method public final resetLocatedApp()V
    .locals 1

    iget-object p0, p0, Lqf/d;->i:Landroid/view/View;

    const-string v0, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.IconView"

    invoke-static {p0, v0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/iconview/IconView;->stopBounceAnimation()V

    return-void
.end method

.method public final setEnableDrawingMonitor()V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/Honey$DefaultImpls;->setEnableDrawingMonitor(Lcom/honeyspace/sdk/Honey;)V

    return-void
.end method

.method public final setStandAlone()V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/Honey$DefaultImpls;->setStandAlone(Lcom/honeyspace/sdk/Honey;)V

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .locals 5

    iget-object v0, p0, Lqf/d;->j:Ljava/lang/String;

    const-string v1, ": "

    const-string v2, "IconHoney"

    const/4 v3, 0x0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    neg-int v0, v0

    iget-object v4, p0, Lqf/d;->j:Ljava/lang/String;

    if-eqz v4, :cond_1

    iget-object p0, p0, Lqf/d;->k:Lrf/a;

    if-eqz p0, :cond_0

    iget-object p0, p0, Lrf/a;->h:Lcom/honeyspace/sdk/source/entity/IconItem;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lcom/honeyspace/sdk/source/entity/IconItem;->getLabel()Landroidx/lifecycle/MutableLiveData;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object p0

    move-object v3, p0

    check-cast v3, Ljava/lang/CharSequence;

    :cond_0
    const-string p0, ", "

    invoke-static {v2, v0, v1, v4, p0}, Li4/e;->l(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    const-string p0, "iconType"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_2
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    neg-int v0, v0

    iget-object p0, p0, Lqf/d;->k:Lrf/a;

    if-eqz p0, :cond_3

    iget-object p0, p0, Lrf/a;->h:Lcom/honeyspace/sdk/source/entity/IconItem;

    if-eqz p0, :cond_3

    invoke-interface {p0}, Lcom/honeyspace/sdk/source/entity/IconItem;->getLabel()Landroidx/lifecycle/MutableLiveData;

    move-result-object p0

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object p0

    move-object v3, p0

    check-cast v3, Ljava/lang/CharSequence;

    :cond_3
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final updateData(Lcom/honeyspace/sdk/HoneyData;)V
    .locals 4

    const-string v0, "honeyData"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lqf/d;->honeyData:Lcom/honeyspace/sdk/HoneyData;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/HoneyData;->getData()Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    iget-object v0, p0, Lqf/d;->k:Lrf/a;

    if-eqz v0, :cond_3

    invoke-virtual {p1}, Lcom/honeyspace/sdk/HoneyData;->getData()Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_3

    const/4 v1, 0x0

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type kotlin.String"

    invoke-static {v1, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/String;

    iput-object v1, p0, Lqf/d;->j:Ljava/lang/String;

    const/4 v1, 0x1

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    instance-of v1, p1, Lcom/honeyspace/sdk/source/entity/IconItem;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    check-cast p1, Lcom/honeyspace/sdk/source/entity/IconItem;

    goto :goto_0

    :cond_1
    move-object p1, v2

    :goto_0
    if-eqz p1, :cond_3

    invoke-interface {p1}, Lcom/honeyspace/sdk/source/entity/IconItem;->getBadgeType()Landroidx/lifecycle/MutableLiveData;

    move-result-object v1

    iget-object v3, p0, Lqf/d;->badgeInfoUpdater:Lcom/honeyspace/ui/common/util/BadgeInfoUpdater;

    if-eqz v3, :cond_2

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/util/BadgeInfoUpdater;->getBadgeType()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v2

    invoke-interface {v2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    invoke-virtual {p0, p1}, Lqf/d;->c(Lcom/honeyspace/sdk/source/entity/IconItem;)V

    invoke-virtual {v0, p1}, Lrf/a;->d(Lcom/honeyspace/sdk/source/entity/IconItem;)V

    goto :goto_1

    :cond_2
    const-string p0, "badgeInfoUpdater"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_3
    :goto_1
    return-void
.end method

.method public final updateHoneyInfo(Lcom/honeyspace/sdk/HoneyInfo;)V
    .locals 1

    const-string v0, "honeyInfo"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lqf/d;->honeyInfo:Lcom/honeyspace/sdk/HoneyInfo;

    return-void
.end method
