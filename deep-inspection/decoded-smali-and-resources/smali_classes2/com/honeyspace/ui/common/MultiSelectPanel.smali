.class public abstract Lcom/honeyspace/ui/common/MultiSelectPanel;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/sdk/MultiSelectModel;
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/MultiSelectPanel$Companion;,
        Lcom/honeyspace/ui/common/MultiSelectPanel$RemoveReason;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/ui/common/MultiSelectPanel$Companion;

.field public static final DISABLED_BUTTON_ALPHA:F = 0.4f

.field public static final ENABLED_BUTTON_ALPHA:F = 1.0f

.field public static final INVALID_ID:I = -0x1


# instance fields
.field private final _createFolderButtonEnabled:Landroidx/lifecycle/MutableLiveData;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/lifecycle/MutableLiveData<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final _multiSelectPanelProgress:Landroidx/lifecycle/MutableLiveData;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/lifecycle/MutableLiveData<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private final _uninstallButtonEnabled:Landroidx/lifecycle/MutableLiveData;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/lifecycle/MutableLiveData<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final _uninstallButtonName:Landroidx/lifecycle/MutableLiveData;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/lifecycle/MutableLiveData<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private allOpenFolderItemSelected:Z

.field private canClickButton:Z

.field private final cannotDisableItems:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/honeyspace/sdk/source/entity/IconItem;",
            ">;"
        }
    .end annotation
.end field

.field private final context:Landroid/content/Context;

.field private final createFolderButtonEnabled:Landroidx/lifecycle/LiveData;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/lifecycle/LiveData<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final disableCandidateAppCache:Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;

.field private isCannotDisableItems:Z

.field private final isDarkMode:Z

.field private isDexDockedFolder:Z

.field private final isTablet:Z

.field private layoutStyle:Lcom/honeyspace/ui/common/model/LayoutStyle;

.field private final multiSelectPanelProgress:Landroidx/lifecycle/LiveData;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/lifecycle/LiveData<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private openFolderId:I

.field private final pendingUninstallItems:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/honeyspace/sdk/source/entity/AppItem;",
            ">;"
        }
    .end annotation
.end field

.field private removeReason:Lcom/honeyspace/ui/common/MultiSelectPanel$RemoveReason;

.field private final saLogging$delegate:Lmm/d;

.field private final selectedItems:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/honeyspace/sdk/source/entity/BaseItem;",
            ">;"
        }
    .end annotation
.end field

.field private final selectedItemsFromType:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Lcom/honeyspace/ui/common/drag/DragType;",
            ">;"
        }
    .end annotation
.end field

.field private final selectedViews:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/honeyspace/ui/common/iconview/IconView;",
            ">;"
        }
    .end annotation
.end field

.field private final tag:Ljava/lang/String;

.field private toast:Landroid/widget/Toast;

.field private final uninstallButtonEnabled:Landroidx/lifecycle/LiveData;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/lifecycle/LiveData<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final uninstallButtonName:Landroidx/lifecycle/LiveData;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/lifecycle/LiveData<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/ui/common/MultiSelectPanel$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/MultiSelectPanel$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/MultiSelectPanel;->Companion:Lcom/honeyspace/ui/common/MultiSelectPanel$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "disableCandidateAppCache"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->context:Landroid/content/Context;

    iput-object p2, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->disableCandidateAppCache:Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;

    const-string p2, "MultiSelectPanel"

    iput-object p2, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->tag:Ljava/lang/String;

    sget-object p2, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result p2

    iput-boolean p2, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->isTablet:Z

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->selectedItems:Ljava/util/ArrayList;

    new-instance p2, Ljava/util/HashMap;

    invoke-direct {p2}, Ljava/util/HashMap;-><init>()V

    iput-object p2, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->selectedItemsFromType:Ljava/util/HashMap;

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->selectedViews:Ljava/util/ArrayList;

    new-instance p2, Landroidx/lifecycle/MutableLiveData;

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-direct {p2, v0}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    iput-object p2, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->_multiSelectPanelProgress:Landroidx/lifecycle/MutableLiveData;

    iput-object p2, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->multiSelectPanelProgress:Landroidx/lifecycle/LiveData;

    new-instance p2, Landroidx/lifecycle/MutableLiveData;

    sget v0, Lcom/honeyspace/ui/common/R$string;->multi_select_disable:I

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p2, v0}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    iput-object p2, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->_uninstallButtonName:Landroidx/lifecycle/MutableLiveData;

    iput-object p2, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->uninstallButtonName:Landroidx/lifecycle/LiveData;

    new-instance p2, Landroidx/lifecycle/MutableLiveData;

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-direct {p2, v0}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    iput-object p2, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->_uninstallButtonEnabled:Landroidx/lifecycle/MutableLiveData;

    iput-object p2, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->uninstallButtonEnabled:Landroidx/lifecycle/LiveData;

    new-instance p2, Landroidx/lifecycle/MutableLiveData;

    invoke-direct {p2, v0}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    iput-object p2, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->_createFolderButtonEnabled:Landroidx/lifecycle/MutableLiveData;

    iput-object p2, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->createFolderButtonEnabled:Landroidx/lifecycle/LiveData;

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->pendingUninstallItems:Ljava/util/ArrayList;

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->cannotDisableItems:Ljava/util/ArrayList;

    const/4 p2, -0x1

    iput p2, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->openFolderId:I

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    iget p1, p1, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 p1, p1, 0x30

    const/16 p2, 0x20

    const/4 v0, 0x1

    if-ne p1, p2, :cond_0

    move p1, v0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-boolean p1, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->isDarkMode:Z

    iput-boolean v0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->canClickButton:Z

    new-instance p1, Lcom/honeyspace/ui/common/MultiSelectPanel$saLogging$2;

    invoke-direct {p1, p0}, Lcom/honeyspace/ui/common/MultiSelectPanel$saLogging$2;-><init>(Lcom/honeyspace/ui/common/MultiSelectPanel;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->saLogging$delegate:Lmm/d;

    sget-object p1, Lcom/honeyspace/ui/common/MultiSelectPanel$RemoveReason;->OTHERS:Lcom/honeyspace/ui/common/MultiSelectPanel$RemoveReason;

    iput-object p1, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->removeReason:Lcom/honeyspace/ui/common/MultiSelectPanel$RemoveReason;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->updateLayoutStyle()V

    return-void
.end method

.method public static synthetic a(Ljava/lang/Object;Lum/c;)Z
    .locals 0

    invoke-static {p1, p0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->removeItem$lambda$5(Lum/c;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static final synthetic access$getContext$p(Lcom/honeyspace/ui/common/MultiSelectPanel;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->context:Landroid/content/Context;

    return-object p0
.end method

.method public static synthetic addItem$default(Lcom/honeyspace/ui/common/MultiSelectPanel;Lcom/honeyspace/sdk/source/entity/BaseItem;Lcom/honeyspace/ui/common/iconview/IconView;Lcom/honeyspace/ui/common/drag/DragType;ILjava/lang/Object;)V
    .locals 1

    if-nez p5, :cond_2

    and-int/lit8 p5, p4, 0x2

    const/4 v0, 0x0

    if-eqz p5, :cond_0

    move-object p2, v0

    :cond_0
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_1

    move-object p3, v0

    :cond_1
    invoke-virtual {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/MultiSelectPanel;->addItem(Lcom/honeyspace/sdk/source/entity/BaseItem;Lcom/honeyspace/ui/common/iconview/IconView;Lcom/honeyspace/ui/common/drag/DragType;)V

    return-void

    :cond_2
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "Super calls with default arguments not supported in this target, function: addItem"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static synthetic b(Lcom/honeyspace/ui/common/MultiSelectPanel;)V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->runPendingUninstall$lambda$12(Lcom/honeyspace/ui/common/MultiSelectPanel;)V

    return-void
.end method

.method public static synthetic c(Ljava/lang/Object;Lum/c;)Z
    .locals 0

    invoke-static {p1, p0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->removeItem$lambda$6(Lum/c;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private final canBeDisabled(Lcom/honeyspace/sdk/source/entity/BaseItem;)Z
    .locals 2

    instance-of v0, p1, Lcom/honeyspace/sdk/source/entity/AppItem;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->disableCandidateAppCache:Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;

    iget-object p0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->context:Landroid/content/Context;

    check-cast p1, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object p1

    invoke-virtual {v0, p0, v1, p1}, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->canDisable(Landroid/content/Context;Ljava/lang/String;Landroid/os/UserHandle;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private final canUninstall(Lcom/honeyspace/sdk/source/entity/BaseItem;)Z
    .locals 2

    instance-of v0, p1, Lcom/honeyspace/sdk/source/entity/AppItem;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->disableCandidateAppCache:Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;

    iget-object p0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->context:Landroid/content/Context;

    check-cast p1, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object p1

    invoke-virtual {v0, p0, v1, p1}, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->canUninstall(Landroid/content/Context;Ljava/lang/String;Landroid/os/UserHandle;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private final getCannotDisableItemsText(Ljava/util/List;)Ljava/lang/String;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Lcom/honeyspace/sdk/source/entity/IconItem;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const-string v1, ""

    if-eqz v0, :cond_0

    return-object v1

    :cond_0
    const/4 v0, 0x0

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    instance-of v2, v2, Lcom/honeyspace/sdk/source/entity/FolderItem;

    if-eqz v2, :cond_1

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/source/entity/IconItem;

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/entity/IconItem;->getLabel()Landroidx/lifecycle/MutableLiveData;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->context:Landroid/content/Context;

    sget v2, Lcom/honeyspace/ui/common/R$string;->folder:I

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_1
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/source/entity/IconItem;

    invoke-interface {v1}, Lcom/honeyspace/sdk/source/entity/IconItem;->getLabel()Landroidx/lifecycle/MutableLiveData;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    const-string v3, "format(format, *args)"

    const/4 v4, 0x1

    if-ne v2, v4, :cond_2

    iget-object p0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->context:Landroid/content/Context;

    sget p1, Lcom/honeyspace/ui/common/R$string;->multi_select_disable_app_notice_one:I

    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    const-string p1, "context.getString(R.stri\u2026t_disable_app_notice_one)"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-array p1, v4, [Ljava/lang/Object;

    aput-object v1, p1, v0

    invoke-static {p1, v4}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    invoke-static {p0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    iget-object p0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->context:Landroid/content/Context;

    sget v2, Lcom/honeyspace/ui/common/R$string;->multi_select_disable_app_notice_other:I

    invoke-virtual {p0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    const-string v2, "context.getString(R.stri\u2026disable_app_notice_other)"

    invoke-static {p0, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v2, 0x2

    new-array v5, v2, [Ljava/lang/Object;

    aput-object v1, v5, v0

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    sub-int/2addr p1, v4

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v5, v4

    invoke-static {v5, v2}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    invoke-static {p0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    :goto_1
    return-object p0
.end method

.method private final getHasCanBeDisabledItem()Z
    .locals 3

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->getSelectedItems()Ljava/util/ArrayList;

    move-result-object v0

    instance-of v1, v0, Ljava/util/Collection;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/source/entity/BaseItem;

    invoke-direct {p0, v1}, Lcom/honeyspace/ui/common/MultiSelectPanel;->canBeDisabled(Lcom/honeyspace/sdk/source/entity/BaseItem;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v2, 0x1

    :cond_2
    :goto_0
    return v2
.end method

.method private final getHasFolderItem()Z
    .locals 2

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->getSelectedItems()Ljava/util/ArrayList;

    move-result-object p0

    instance-of v0, p0, Ljava/util/Collection;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/source/entity/BaseItem;

    instance-of v0, v0, Lcom/honeyspace/sdk/source/entity/FolderItem;

    if-eqz v0, :cond_1

    const/4 v1, 0x1

    :cond_2
    :goto_0
    return v1
.end method

.method private final getHasUninstallableItem()Z
    .locals 3

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->getSelectedItems()Ljava/util/ArrayList;

    move-result-object v0

    instance-of v1, v0, Ljava/util/Collection;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/source/entity/BaseItem;

    invoke-direct {p0, v1}, Lcom/honeyspace/ui/common/MultiSelectPanel;->canUninstall(Lcom/honeyspace/sdk/source/entity/BaseItem;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v2, 0x1

    :cond_2
    :goto_0
    return v2
.end method

.method private final getMultiSelectDrawable()Landroid/graphics/drawable/Drawable;
    .locals 1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->isDarkFont()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->context:Landroid/content/Context;

    sget v0, Lcom/honeyspace/ui/common/R$drawable;->multi_select_panel_whitebg:I

    invoke-virtual {p0, v0}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    goto :goto_0

    :cond_0
    iget-boolean v0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->isDarkMode:Z

    if-eqz v0, :cond_1

    iget-object p0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->context:Landroid/content/Context;

    sget v0, Lcom/honeyspace/ui/common/R$drawable;->multi_select_panel_darkmode_bg:I

    invoke-virtual {p0, v0}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->isHomeStyle()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object p0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->context:Landroid/content/Context;

    sget v0, Lcom/honeyspace/ui/common/R$drawable;->multi_select_panel_home_bg:I

    invoke-virtual {p0, v0}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    goto :goto_0

    :cond_2
    iget-object p0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->context:Landroid/content/Context;

    sget v0, Lcom/honeyspace/ui/common/R$drawable;->multi_select_panel_bg:I

    invoke-virtual {p0, v0}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method private final getMultiSelectDrawableTablet()Landroid/graphics/drawable/Drawable;
    .locals 1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->isDarkFont()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->context:Landroid/content/Context;

    sget v0, Lcom/honeyspace/ui/common/R$drawable;->multi_select_panel_whitebg_tablet:I

    invoke-virtual {p0, v0}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    goto :goto_0

    :cond_0
    iget-boolean v0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->isDarkMode:Z

    if-eqz v0, :cond_1

    iget-object p0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->context:Landroid/content/Context;

    sget v0, Lcom/honeyspace/ui/common/R$drawable;->multi_select_panel_darkmode_bg_tablet:I

    invoke-virtual {p0, v0}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->isHomeStyle()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object p0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->context:Landroid/content/Context;

    sget v0, Lcom/honeyspace/ui/common/R$drawable;->multi_select_panel_home_bg_tablet:I

    invoke-virtual {p0, v0}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    goto :goto_0

    :cond_2
    iget-object p0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->context:Landroid/content/Context;

    sget v0, Lcom/honeyspace/ui/common/R$drawable;->multi_select_panel_bg_tablet:I

    invoke-virtual {p0, v0}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method private final hideWithProgress(F)F
    .locals 1

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/MultiSelectPanel;->showWithProgress(F)F

    move-result p0

    sub-float/2addr v0, p0

    return v0
.end method

.method private static final removeItem$lambda$5(Lum/c;Ljava/lang/Object;)Z
    .locals 1

    const-string v0, "$tmp0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p0, p1}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method private static final removeItem$lambda$6(Lum/c;Ljava/lang/Object;)Z
    .locals 1

    const-string v0, "$tmp0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p0, p1}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method private static final runPendingUninstall$lambda$12(Lcom/honeyspace/ui/common/MultiSelectPanel;)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->cannotDisableItems:Ljava/util/ArrayList;

    invoke-direct {p0, v0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->getCannotDisableItemsText(Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->showToast(Ljava/lang/String;)V

    return-void
.end method

.method private final showWithProgress(F)F
    .locals 0

    const/high16 p0, 0x3f800000    # 1.0f

    mul-float/2addr p1, p0

    return p1
.end method

.method private final updateButtonStatus()V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->updateFolderButtonStatus()V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->updateUninstallButtonStatus()V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->updateRemoveButtonStatus()V

    return-void
.end method

.method private final updateFolderButtonStatus()V
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->_createFolderButtonEnabled:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->getSelectedItems()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x2

    if-lt v1, v2, :cond_0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->getHasFolderItem()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method private final updateUninstallButtonStatus()V
    .locals 3

    invoke-direct {p0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->getHasUninstallableItem()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->_uninstallButtonName:Landroidx/lifecycle/MutableLiveData;

    iget-object v1, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->context:Landroid/content/Context;

    sget v2, Lcom/honeyspace/ui/common/R$string;->multi_select_uninstall:I

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    iget-object p0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->_uninstallButtonEnabled:Landroidx/lifecycle/MutableLiveData;

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0, v0}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->getHasCanBeDisabledItem()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->_uninstallButtonName:Landroidx/lifecycle/MutableLiveData;

    iget-object v1, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->context:Landroid/content/Context;

    sget v2, Lcom/honeyspace/ui/common/R$string;->multi_select_disable:I

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    iget-object p0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->_uninstallButtonEnabled:Landroidx/lifecycle/MutableLiveData;

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0, v0}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->getSelectedItems()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->_uninstallButtonName:Landroidx/lifecycle/MutableLiveData;

    iget-object v1, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->context:Landroid/content/Context;

    sget v2, Lcom/honeyspace/ui/common/R$string;->multi_select_disable:I

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    :cond_2
    iget-object p0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->_uninstallButtonEnabled:Landroidx/lifecycle/MutableLiveData;

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p0, v0}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    :goto_0
    return-void
.end method


# virtual methods
.method public addItem(Lcom/honeyspace/sdk/source/entity/BaseItem;)V
    .locals 1

    const-string v0, "item"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 1
    invoke-virtual {p0, p1, v0, v0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->addItem(Lcom/honeyspace/sdk/source/entity/BaseItem;Lcom/honeyspace/ui/common/iconview/IconView;Lcom/honeyspace/ui/common/drag/DragType;)V

    return-void
.end method

.method public final addItem(Lcom/honeyspace/sdk/source/entity/BaseItem;Lcom/honeyspace/ui/common/iconview/IconView;Lcom/honeyspace/ui/common/drag/DragType;)V
    .locals 1

    const-string v0, "item"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->getSelectedItems()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 3
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->getSelectedItems()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    if-eqz p2, :cond_0

    .line 4
    iget-object v0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->selectedViews:Ljava/util/ArrayList;

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    if-eqz p3, :cond_1

    .line 5
    iget-object p2, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->selectedItemsFromType:Ljava/util/HashMap;

    invoke-interface {p1}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p2, p1, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 6
    :cond_1
    invoke-direct {p0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->updateButtonStatus()V

    return-void
.end method

.method public final addItemView(Lcom/honeyspace/ui/common/iconview/IconView;)V
    .locals 4

    const-string v0, "selectItemView"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->selectedViews:Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/iconview/IconView;->getItemId()I

    move-result v2

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/iconview/IconView;->getItemId()I

    move-result v3

    if-ne v2, v3, :cond_1

    const/4 v2, 0x1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    if-eqz v2, :cond_0

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    :goto_1
    if-nez v1, :cond_3

    iget-object p0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->selectedViews:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_3
    return-void
.end method

.method public final allOpenFolderItemSelected(Z)V
    .locals 1

    iput-boolean p1, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->allOpenFolderItemSelected:Z

    iget-object v0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->_createFolderButtonEnabled:Landroidx/lifecycle/MutableLiveData;

    if-nez p1, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->getSelectedItems()Ljava/util/ArrayList;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

    const/4 p1, 0x1

    if-le p0, p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method public final changeSelectStateProgress(Lcom/honeyspace/sdk/HoneyState;Lcom/honeyspace/sdk/HoneyState;F)V
    .locals 1

    const-string v0, "currentHoneyState"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "changedState"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of p2, p2, Lcom/honeyspace/sdk/SelectMode;

    if-eqz p2, :cond_0

    iget-object p1, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->_multiSelectPanelProgress:Landroidx/lifecycle/MutableLiveData;

    invoke-direct {p0, p3}, Lcom/honeyspace/ui/common/MultiSelectPanel;->showWithProgress(F)F

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    instance-of p1, p1, Lcom/honeyspace/sdk/SelectMode;

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->_multiSelectPanelProgress:Landroidx/lifecycle/MutableLiveData;

    invoke-direct {p0, p3}, Lcom/honeyspace/ui/common/MultiSelectPanel;->hideWithProgress(F)F

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public final changeSelectStateStart()V
    .locals 1

    const/4 v0, -0x1

    iput v0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->openFolderId:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->allOpenFolderItemSelected:Z

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->canClickButton:Z

    return-void
.end method

.method public final clearItemView()V
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->selectedViews:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->clear()V

    return-void
.end method

.method public abstract createFolder()V
.end method

.method public final destroy()V
    .locals 11

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->getSelectedItems()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->selectedViews:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->selectedItemsFromType:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->getSaLogging()Lcom/honeyspace/common/log/SALogging;

    move-result-object v1

    iget-object v2, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->context:Landroid/content/Context;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->getScreenIdForLogging()Ljava/lang/String;

    move-result-object v3

    const-string v4, "1060"

    const-wide/16 v5, 0x0

    iget-object v0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->removeReason:Lcom/honeyspace/ui/common/MultiSelectPanel$RemoveReason;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/MultiSelectPanel$RemoveReason;->getLogDetail()Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x0

    const/16 v9, 0x28

    const/4 v10, 0x0

    invoke-static/range {v1 .. v10}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    sget-object v0, Lcom/honeyspace/ui/common/MultiSelectPanel$RemoveReason;->OTHERS:Lcom/honeyspace/ui/common/MultiSelectPanel$RemoveReason;

    iput-object v0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->removeReason:Lcom/honeyspace/ui/common/MultiSelectPanel$RemoveReason;

    return-void
.end method

.method public final getBackgroundDrawable()Landroid/graphics/drawable/Drawable;
    .locals 1

    iget-boolean v0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->isTablet:Z

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->getMultiSelectDrawableTablet()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->getMultiSelectDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method public final getBlurShape()Landroid/graphics/drawable/Drawable;
    .locals 1

    iget-boolean v0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->isTablet:Z

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->context:Landroid/content/Context;

    sget v0, Lcom/honeyspace/ui/common/R$drawable;->multi_select_panel_blur_shape_tablet:I

    invoke-virtual {p0, v0}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->context:Landroid/content/Context;

    sget v0, Lcom/honeyspace/ui/common/R$drawable;->multi_select_panel_blur_shape:I

    invoke-virtual {p0, v0}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method public final getCanClickButton()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->canClickButton:Z

    return p0
.end method

.method public final getCreateFolderButtonEnabled()Landroidx/lifecycle/LiveData;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroidx/lifecycle/LiveData<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->createFolderButtonEnabled:Landroidx/lifecycle/LiveData;

    return-object p0
.end method

.method public final getItemView(Lcom/honeyspace/sdk/source/entity/BaseItem;)Lcom/honeyspace/ui/common/iconview/IconView;
    .locals 3

    const-string v0, "item"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->selectedViews:Ljava/util/ArrayList;

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/iconview/IconView;->getItemId()I

    move-result v1

    invoke-interface {p1}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v2

    if-ne v1, v2, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_0

    goto :goto_1

    :cond_2
    const/4 v0, 0x0

    :goto_1
    check-cast v0, Lcom/honeyspace/ui/common/iconview/IconView;

    return-object v0
.end method

.method public final getLayoutStyle()Lcom/honeyspace/ui/common/model/LayoutStyle;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->layoutStyle:Lcom/honeyspace/ui/common/model/LayoutStyle;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "layoutStyle"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getMultiSelectPanelProgress()Landroidx/lifecycle/LiveData;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroidx/lifecycle/LiveData<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->multiSelectPanelProgress:Landroidx/lifecycle/LiveData;

    return-object p0
.end method

.method public final getOpenFolderId()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->openFolderId:I

    return p0
.end method

.method public abstract getRemoveButtonEnabled()Landroidx/lifecycle/LiveData;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroidx/lifecycle/LiveData<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end method

.method public final getRemoveReason()Lcom/honeyspace/ui/common/MultiSelectPanel$RemoveReason;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->removeReason:Lcom/honeyspace/ui/common/MultiSelectPanel$RemoveReason;

    return-object p0
.end method

.method public abstract getRemoveShow()Ljava/lang/Integer;
.end method

.method public final getSaLogging()Lcom/honeyspace/common/log/SALogging;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->saLogging$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/log/SALogging;

    return-object p0
.end method

.method public abstract getScreenIdForLogging()Ljava/lang/String;
.end method

.method public final getSelectedItemCount()I
    .locals 0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->getSelectedItems()Ljava/util/ArrayList;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

    return p0
.end method

.method public getSelectedItems()Ljava/util/ArrayList;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/honeyspace/sdk/source/entity/BaseItem;",
            ">;"
        }
    .end annotation

    .line 2
    iget-object p0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->selectedItems:Ljava/util/ArrayList;

    return-object p0
.end method

.method public bridge synthetic getSelectedItems()Ljava/util/List;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->getSelectedItems()Ljava/util/ArrayList;

    move-result-object p0

    return-object p0
.end method

.method public final getSelectedItemsFromType()Ljava/util/HashMap;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Lcom/honeyspace/ui/common/drag/DragType;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->selectedItemsFromType:Ljava/util/HashMap;

    return-object p0
.end method

.method public final getSelectedViews()Ljava/util/ArrayList;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/honeyspace/ui/common/iconview/IconView;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->selectedViews:Ljava/util/ArrayList;

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final getUninstallButtonEnabled()Landroidx/lifecycle/LiveData;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroidx/lifecycle/LiveData<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->uninstallButtonEnabled:Landroidx/lifecycle/LiveData;

    return-object p0
.end method

.method public final getUninstallButtonName()Landroidx/lifecycle/LiveData;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroidx/lifecycle/LiveData<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->uninstallButtonName:Landroidx/lifecycle/LiveData;

    return-object p0
.end method

.method public abstract isDarkFont()Z
.end method

.method public final isDarkMode()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->isDarkMode:Z

    return p0
.end method

.method public final isDexDockedFolder()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->isDexDockedFolder:Z

    return p0
.end method

.method public abstract isHomeStyle()Z
.end method

.method public final isTablet()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->isTablet:Z

    return p0
.end method

.method public final onCreateFolderButtonClick()V
    .locals 11

    iget-boolean v0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->canClickButton:Z

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onCreateFolderButtonClick "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->canClickButton:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->getSaLogging()Lcom/honeyspace/common/log/SALogging;

    move-result-object v1

    iget-object v2, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->context:Landroid/content/Context;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->getScreenIdForLogging()Ljava/lang/String;

    move-result-object v3

    const-string v4, "1054"

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->getSelectedItems()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    int-to-long v5, v0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/16 v9, 0x30

    const/4 v10, 0x0

    invoke-static/range {v1 .. v10}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    iget-boolean v0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->allOpenFolderItemSelected:Z

    const-string v1, "context.resources.getStr\u2026_notice\n                )"

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v2, Lcom/honeyspace/ui/common/R$string;->multi_select_create_folder_all_folder_items_notice:I

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->showToast(Ljava/lang/String;)V

    return-void

    :cond_1
    invoke-direct {p0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->getHasFolderItem()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v2, Lcom/honeyspace/ui/common/R$string;->multi_select_create_folder_select_folder_notice:I

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->showToast(Ljava/lang/String;)V

    return-void

    :cond_2
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->getSelectedItems()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x2

    if-ge v0, v1, :cond_3

    iget-object v0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/honeyspace/ui/common/R$string;->multi_select_create_folder_one_item_notice:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "context.resources.getStr\u2026e_folder_one_item_notice)"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->showToast(Ljava/lang/String;)V

    return-void

    :cond_3
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->canClickButton:Z

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->createFolder()V

    return-void
.end method

.method public onRemoveButtonClick()V
    .locals 0

    return-void
.end method

.method public final onUninstallButtonClick()V
    .locals 10

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->getSaLogging()Lcom/honeyspace/common/log/SALogging;

    move-result-object v0

    iget-object v1, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->context:Landroid/content/Context;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->getScreenIdForLogging()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->getHasUninstallableItem()Z

    move-result v3

    if-eqz v3, :cond_0

    const-string v3, "1051"

    goto :goto_0

    :cond_0
    const-string v3, "1052"

    :goto_0
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->getSelectedItems()Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    int-to-long v4, v4

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v8, 0x30

    const/4 v9, 0x0

    invoke-static/range {v0 .. v9}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->getSelectedItems()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    :cond_1
    iget-object v0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->pendingUninstallItems:Ljava/util/ArrayList;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->getSelectedItems()Ljava/util/ArrayList;

    move-result-object v1

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_2
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    instance-of v4, v3, Lcom/honeyspace/sdk/source/entity/AppItem;

    if-eqz v4, :cond_2

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_3
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_4
    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v3, :cond_7

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v6, v3

    check-cast v6, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-direct {p0, v6}, Lcom/honeyspace/ui/common/MultiSelectPanel;->canUninstall(Lcom/honeyspace/sdk/source/entity/BaseItem;)Z

    move-result v7

    if-nez v7, :cond_5

    invoke-direct {p0, v6}, Lcom/honeyspace/ui/common/MultiSelectPanel;->canBeDisabled(Lcom/honeyspace/sdk/source/entity/BaseItem;)Z

    move-result v6

    if-eqz v6, :cond_6

    :cond_5
    move v4, v5

    :cond_6
    if-eqz v4, :cond_4

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_7
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    iget-object v0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->cannotDisableItems:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->cannotDisableItems:Ljava/util/ArrayList;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->getSelectedItems()Ljava/util/ArrayList;

    move-result-object v1

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_8
    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v6, v3

    check-cast v6, Lcom/honeyspace/sdk/source/entity/BaseItem;

    instance-of v7, v6, Lcom/honeyspace/sdk/source/entity/AppItem;

    if-eqz v7, :cond_9

    invoke-direct {p0, v6}, Lcom/honeyspace/ui/common/MultiSelectPanel;->canUninstall(Lcom/honeyspace/sdk/source/entity/BaseItem;)Z

    move-result v8

    if-nez v8, :cond_9

    invoke-direct {p0, v6}, Lcom/honeyspace/ui/common/MultiSelectPanel;->canBeDisabled(Lcom/honeyspace/sdk/source/entity/BaseItem;)Z

    move-result v8

    if-eqz v8, :cond_a

    :cond_9
    if-nez v7, :cond_b

    instance-of v6, v6, Lcom/honeyspace/sdk/source/entity/IconItem;

    if-eqz v6, :cond_b

    :cond_a
    move v6, v5

    goto :goto_4

    :cond_b
    move v6, v4

    :goto_4
    if-eqz v6, :cond_8

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_c
    new-instance v1, Ljava/util/ArrayList;

    const/16 v3, 0xa

    invoke-static {v2, v3}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v3

    invoke-direct {v1, v3}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_5
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_d

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/sdk/source/entity/BaseItem;

    const-string v4, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.IconItem"

    invoke-static {v3, v4}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Lcom/honeyspace/sdk/source/entity/IconItem;

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_5

    :cond_d
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    iget-object v0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->pendingUninstallItems:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_e

    iget-object v0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->cannotDisableItems:Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    xor-int/2addr v0, v5

    if-eqz v0, :cond_e

    iget-object v0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->cannotDisableItems:Ljava/util/ArrayList;

    invoke-direct {p0, v0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->getCannotDisableItemsText(Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->showToast(Ljava/lang/String;)V

    return-void

    :cond_e
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->uninstall()V

    return-void
.end method

.method public removeItem(Lcom/honeyspace/sdk/source/entity/BaseItem;)V
    .locals 4

    const-string v0, "item"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->getSelectedItems()Ljava/util/ArrayList;

    move-result-object v0

    new-instance v1, Lcom/honeyspace/ui/common/MultiSelectPanel$removeItem$1;

    invoke-direct {v1, p1}, Lcom/honeyspace/ui/common/MultiSelectPanel$removeItem$1;-><init>(Lcom/honeyspace/sdk/source/entity/BaseItem;)V

    new-instance v2, Lu4/o0;

    const/16 v3, 0x17

    invoke-direct {v2, v3, v1}, Lu4/o0;-><init>(ILum/c;)V

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->removeIf(Ljava/util/function/Predicate;)Z

    iget-object v0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->selectedViews:Ljava/util/ArrayList;

    new-instance v1, Lcom/honeyspace/ui/common/MultiSelectPanel$removeItem$2;

    invoke-direct {v1, p1}, Lcom/honeyspace/ui/common/MultiSelectPanel$removeItem$2;-><init>(Lcom/honeyspace/sdk/source/entity/BaseItem;)V

    new-instance v2, Lu4/o0;

    const/16 v3, 0x18

    invoke-direct {v2, v3, v1}, Lu4/o0;-><init>(ILum/c;)V

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->removeIf(Ljava/util/function/Predicate;)Z

    iget-object v0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->selectedItemsFromType:Ljava/util/HashMap;

    invoke-interface {p1}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {p0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->updateButtonStatus()V

    return-void
.end method

.method public final runPendingUninstall()V
    .locals 10

    iget-object v0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->pendingUninstallItems:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->isCannotDisableItems:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->cannotDisableItems:Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    xor-int/2addr v0, v2

    if-eqz v0, :cond_0

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v2, Lcom/honeyspace/ui/common/g;

    invoke-direct {v2, p0, v1}, Lcom/honeyspace/ui/common/g;-><init>(Lcom/honeyspace/ui/common/MultiSelectPanel;I)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    iput-boolean v1, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->isCannotDisableItems:Z

    :cond_0
    return-void

    :cond_1
    iget-object v0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->pendingUninstallItems:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/source/entity/AppItem;

    iget-object v1, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->pendingUninstallItems:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->cannotDisableItems:Ljava/util/ArrayList;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    xor-int/2addr v1, v2

    if-eqz v1, :cond_2

    iput-boolean v2, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->isCannotDisableItems:Z

    :cond_2
    const-string v1, "it"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->canUninstall(Lcom/honeyspace/sdk/source/entity/BaseItem;)Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "uninstall "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    sget-object v1, Lcom/honeyspace/ui/common/DualAppUtils;->INSTANCE:Lcom/honeyspace/ui/common/DualAppUtils;

    iget-object v3, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->context:Landroid/content/Context;

    invoke-virtual {v1, v3}, Lcom/honeyspace/ui/common/DualAppUtils;->supportDualApp(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object v3

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v4

    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Lcom/honeyspace/ui/common/DualAppUtils;->isDualApp(Landroid/os/UserHandle;Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_3

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object v3

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v4

    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Lcom/honeyspace/ui/common/DualAppUtils;->hasDualApp(Landroid/os/UserHandle;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_4

    :cond_3
    iget-object v3, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->context:Landroid/content/Context;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v4

    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v5

    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object v5

    invoke-virtual {v1, v3, v4, v5}, Lcom/honeyspace/ui/common/DualAppUtils;->uninstallOrDisableDualApp(Landroid/content/Context;Ljava/lang/String;Landroid/os/UserHandle;)Z

    goto :goto_0

    :cond_4
    sget-object v1, Lcom/honeyspace/ui/common/util/PackageUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/PackageUtils;

    iget-object p0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->context:Landroid/content/Context;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v2

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object v0

    invoke-virtual {v1, p0, v2, v0}, Lcom/honeyspace/ui/common/util/PackageUtils;->startUninstallActivity(Landroid/content/Context;Landroid/content/ComponentName;Landroid/os/UserHandle;)Z

    goto :goto_1

    :cond_5
    :goto_0
    invoke-direct {p0, v0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->canBeDisabled(Lcom/honeyspace/sdk/source/entity/BaseItem;)Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "disable "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    sget-object v3, Lcom/honeyspace/ui/common/util/DisableAppConfirmationDialog;->Companion:Lcom/honeyspace/ui/common/util/DisableAppConfirmationDialog$Companion;

    iget-object v1, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->context:Landroid/content/Context;

    const-string v4, "null cannot be cast to non-null type android.app.Activity"

    invoke-static {v1, v4}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v4, v1

    check-cast v4, Landroid/app/Activity;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object v5

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/AppItem;->getLabel()Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    iget-object v0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->context:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v8

    new-instance v9, Lcom/honeyspace/ui/common/g;

    invoke-direct {v9, p0, v2}, Lcom/honeyspace/ui/common/g;-><init>(Lcom/honeyspace/ui/common/MultiSelectPanel;I)V

    invoke-virtual/range {v3 .. v9}, Lcom/honeyspace/ui/common/util/DisableAppConfirmationDialog$Companion;->createAndShow(Landroid/app/Activity;Landroid/os/UserHandle;Ljava/lang/String;Ljava/lang/String;Landroid/app/FragmentManager;Ljava/lang/Runnable;)V

    :cond_6
    :goto_1
    return-void
.end method

.method public final setCanClickButton(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->canClickButton:Z

    return-void
.end method

.method public final setDexDockedFolder(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->isDexDockedFolder:Z

    return-void
.end method

.method public final setOpenFolderId(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->openFolderId:I

    return-void
.end method

.method public final setRemoveReason(Lcom/honeyspace/ui/common/MultiSelectPanel$RemoveReason;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->removeReason:Lcom/honeyspace/ui/common/MultiSelectPanel$RemoveReason;

    return-void
.end method

.method public final showToast(Ljava/lang/String;)V
    .locals 2

    const-string v0, "text"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->toast:Landroid/widget/Toast;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/widget/Toast;->cancel()V

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->context:Landroid/content/Context;

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->toast:Landroid/widget/Toast;

    return-void
.end method

.method public abstract uninstall()V
.end method

.method public final updateLayoutStyle()V
    .locals 2

    new-instance v0, Lcom/honeyspace/ui/common/model/LayoutStyle;

    iget-object v1, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/model/LayoutStyle;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/honeyspace/ui/common/MultiSelectPanel;->layoutStyle:Lcom/honeyspace/ui/common/model/LayoutStyle;

    return-void
.end method

.method public updateRemoveButtonStatus()V
    .locals 0

    return-void
.end method
