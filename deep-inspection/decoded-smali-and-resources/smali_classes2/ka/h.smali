.class public final Lka/h;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/sdk/source/action/FolderPreClickListener;


# instance fields
.field public final synthetic e:Lka/q;

.field public final synthetic h:Lcom/honeyspace/sdk/source/entity/FolderItem;


# direct methods
.method public constructor <init>(Lka/q;Lcom/honeyspace/sdk/source/entity/FolderItem;)V
    .locals 0

    iput-object p1, p0, Lka/h;->e:Lka/q;

    iput-object p2, p0, Lka/h;->h:Lcom/honeyspace/sdk/source/entity/FolderItem;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;I)Z
    .locals 6

    const-string p2, "view"

    invoke-static {p1, p2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p2, p0, Lka/h;->e:Lka/q;

    iget-object v0, p2, Lka/q;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->f0:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/source/entity/MultiSelectMode;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/MultiSelectMode;->getVisibility()Z

    move-result v0

    if-ne v0, v2, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    if-eqz v0, :cond_7

    check-cast p1, Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/iconview/IconView;->toggleCheckBox()V

    iget-object p0, p0, Lka/h;->h:Lcom/honeyspace/sdk/source/entity/FolderItem;

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getId()I

    move-result p0

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/iconview/IconView;->isChecked()Z

    move-result p1

    iget-object v0, p2, Lka/q;->q:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v5, v3

    check-cast v5, Lha/e;

    invoke-virtual {v5}, Lha/e;->c()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v5

    invoke-interface {v5}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v5

    if-ne v5, p0, :cond_2

    move v5, v2

    goto :goto_1

    :cond_2
    move v5, v1

    :goto_1
    if-eqz v5, :cond_1

    goto :goto_2

    :cond_3
    move-object v3, v4

    :goto_2
    check-cast v3, Lha/e;

    if-eqz v3, :cond_6

    iget-object p0, p2, Lka/q;->i:Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getParent()Lcom/honeyspace/sdk/Honey;

    move-result-object p0

    if-eqz p0, :cond_4

    invoke-interface {p0}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_4

    const p2, 0x7f0a035b

    invoke-virtual {p0, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/FrameLayout;

    if-eqz p0, :cond_4

    invoke-static {p0}, Landroidx/databinding/DataBindingUtil;->getBinding(Landroid/view/View;)Landroidx/databinding/ViewDataBinding;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;

    if-eqz p0, :cond_4

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;->getVm()Lcom/honeyspace/ui/common/MultiSelectPanel;

    move-result-object v4

    :cond_4
    if-eqz v4, :cond_6

    if-eqz p1, :cond_5

    invoke-virtual {v3}, Lha/e;->c()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object p0

    invoke-virtual {v4, p0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->addItem(Lcom/honeyspace/sdk/source/entity/BaseItem;)V

    goto :goto_3

    :cond_5
    invoke-virtual {v3}, Lha/e;->c()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object p0

    invoke-virtual {v4, p0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->removeItem(Lcom/honeyspace/sdk/source/entity/BaseItem;)V

    :cond_6
    :goto_3
    return v2

    :cond_7
    iget-object p0, p2, Lka/q;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    iget-boolean p1, p0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->u0:Z

    if-eqz p1, :cond_8

    const-string p0, "folder preClick, state is changing"

    invoke-static {p2, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v2

    :cond_8
    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->v0:Lcom/honeyspace/sdk/HoneyState;

    sget-object p1, Lcom/honeyspace/sdk/AppScreen$Drag;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$Drag;

    invoke-static {p0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_9

    iget-object p0, p2, Lka/q;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    iget-boolean p0, p0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->h1:Z

    if-eqz p0, :cond_9

    const-string p0, "folder preClick, folder is dragging"

    invoke-static {p2, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v2

    :cond_9
    iget-object p0, p2, Lka/q;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->v0:Lcom/honeyspace/sdk/HoneyState;

    invoke-static {p0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_a

    iget-object p0, p2, Lka/q;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->F()Z

    move-result p0

    if-nez p0, :cond_a

    const-string p0, "folder preClick, in alphabeticOrderMode"

    invoke-static {p2, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v2

    :cond_a
    iget-boolean p0, p2, Lka/q;->w:Z

    if-eqz p0, :cond_b

    sget-object p0, Lcom/honeyspace/common/utils/OverlayAppsHelper;->INSTANCE:Lcom/honeyspace/common/utils/OverlayAppsHelper;

    invoke-virtual {p0}, Lcom/honeyspace/common/utils/OverlayAppsHelper;->sendSaLoggingForTapFolder()V

    :cond_b
    return v1
.end method
