.class public final Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;
.super Landroidx/lifecycle/ViewModel;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Lcom/honeyspace/sdk/database/HoneyDataSource;

.field public final h:Lcom/honeyspace/sdk/source/HoneySpacePackageSource;

.field public final i:Lcom/honeyspace/sdk/HoneySharedData;

.field public final j:Lcom/honeyspace/sdk/source/OpenThemeDataSource;

.field public final k:Ljava/lang/String;

.field public l:Lwa/d;

.field public final m:Ljava/util/ArrayList;

.field public final n:Ljava/util/ArrayList;

.field public o:Ljava/util/List;

.field public p:I

.field public q:I

.field public final r:Ljava/util/LinkedHashMap;

.field public s:Z

.field public t:Ljava/lang/String;

.field public u:I


# direct methods
.method public constructor <init>(Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/sdk/source/HoneySpacePackageSource;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/sdk/source/OpenThemeDataSource;)V
    .locals 1
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "honeyDataSource"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySpacePackageSource"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySharedData"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "openThemeDataSource"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Landroidx/lifecycle/ViewModel;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;->e:Lcom/honeyspace/sdk/database/HoneyDataSource;

    iput-object p2, p0, Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;->h:Lcom/honeyspace/sdk/source/HoneySpacePackageSource;

    iput-object p3, p0, Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;->i:Lcom/honeyspace/sdk/HoneySharedData;

    iput-object p4, p0, Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;->j:Lcom/honeyspace/sdk/source/OpenThemeDataSource;

    const-string p1, "AppPickerViewModel"

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;->k:Ljava/lang/String;

    sget-object p1, Lcom/honeyspace/sdk/HomeScreen$AppPicker;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$AppPicker;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;->m:Ljava/util/ArrayList;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;->n:Ljava/util/ArrayList;

    sget-object p1, Lnm/o;->e:Lnm/o;

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;->o:Ljava/util/List;

    const/4 p1, 0x1

    iput p1, p0, Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;->q:I

    new-instance p1, Ljava/util/LinkedHashMap;

    invoke-direct {p1}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;->r:Ljava/util/LinkedHashMap;

    return-void
.end method


# virtual methods
.method public final a()Ljava/util/List;
    .locals 4

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;->m:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;->h:Lcom/honeyspace/sdk/source/HoneySpacePackageSource;

    sget-object v2, Lcom/honeyspace/sdk/database/field/HiddenType;->USER:Lcom/honeyspace/sdk/database/field/HiddenType;

    invoke-interface {p0, v2}, Lcom/honeyspace/sdk/source/HoneySpacePackageSource;->getHiddenItems(Lcom/honeyspace/sdk/database/field/HiddenType;)Ljava/util/List;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    new-instance v2, Lmm/f;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUserId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-direct {v2, v3, v1}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public final b()Z
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;->l:Lwa/d;

    if-eqz p0, :cond_0

    iget-object p0, p0, Lwa/d;->b:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/ui/window/WindowBounds;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/WindowBounds;->isLandscape()Z

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;->k:Ljava/lang/String;

    return-object p0
.end method
