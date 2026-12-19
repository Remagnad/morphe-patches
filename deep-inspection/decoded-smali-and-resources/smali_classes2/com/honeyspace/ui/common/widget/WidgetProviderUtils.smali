.class public final Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$Companion;,
        Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$ConvertWidgetListData;,
        Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$ParseConvertWidget;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$Companion;

.field private static final EASY_MODE_WIDGET_PACKAGE_NAME:Ljava/lang/String; = "com.sec.android.app.launcher"


# instance fields
.field private allWidgetData:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/honeyspace/ui/common/widget/WidgetListData;",
            ">;"
        }
    .end annotation
.end field

.field private final componentManager:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/honeyspace/common/di/HoneyGeneratedComponentManager<",
            "Lcom/honeyspace/common/di/HoneySpaceComponent;",
            ">;"
        }
    .end annotation
.end field

.field private final context:Landroid/content/Context;

.field private final filteredEntries:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/honeyspace/ui/common/widget/WidgetListData;",
            ">;"
        }
    .end annotation
.end field

.field private final globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

.field private final honeyDataSource$delegate:Lmm/d;

.field private final honeySystemSource:Lcom/honeyspace/sdk/HoneySystemSource;

.field private final tag:Ljava/lang/String;

.field private final widgetSectionList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$ConvertWidgetListData;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->Companion:Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$Companion;

    return-void
.end method

.method public constructor <init>(Lcom/honeyspace/sdk/HoneySystemSource;Landroid/content/Context;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;)V
    .locals 1
    .param p2    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "honeySystemSource"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "context"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "globalSettingsDataSource"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->honeySystemSource:Lcom/honeyspace/sdk/HoneySystemSource;

    iput-object p2, p0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->context:Landroid/content/Context;

    iput-object p3, p0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    const-string p1, "WidgetProviderUtils"

    iput-object p1, p0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->tag:Ljava/lang/String;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->allWidgetData:Ljava/util/ArrayList;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->widgetSectionList:Ljava/util/ArrayList;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->filteredEntries:Ljava/util/ArrayList;

    invoke-static {p2}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p1

    const-class p2, Lcom/honeyspace/common/di/HoneyGeneratedComponentManagerEntryPoint;

    invoke-static {p1, p2}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/common/di/HoneyGeneratedComponentManagerEntryPoint;

    invoke-interface {p1}, Lcom/honeyspace/common/di/HoneyGeneratedComponentManagerEntryPoint;->getHoneySpaceComponent()Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->componentManager:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    new-instance p1, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$honeyDataSource$2;

    invoke-direct {p1, p0}, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$honeyDataSource$2;-><init>(Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->honeyDataSource$delegate:Lmm/d;

    return-void
.end method

.method public static synthetic a(Lum/e;Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->getSearchedWidgets$lambda$1(Lum/e;Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public static final synthetic access$getAllWidgetsData(Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->getAllWidgetsData(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getComponentManager$p(Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;)Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->componentManager:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    return-object p0
.end method

.method public static final synthetic access$getContext$p(Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->context:Landroid/content/Context;

    return-object p0
.end method

.method public static final synthetic access$loadWidgetListLabel(Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;Lcom/honeyspace/sdk/source/entity/ComponentKey;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->loadWidgetListLabel(Lcom/honeyspace/sdk/source/entity/ComponentKey;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private final addConvertWidget(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->widgetSectionList:Ljava/util/ArrayList;

    invoke-virtual {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->getConvertWidgetData(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$ConvertWidgetListData;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static synthetic b(Ljava/lang/Object;Lum/c;)Z
    .locals 0

    invoke-static {p1, p0}, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->removeNonFilteredWidget$lambda$5$lambda$3(Lum/c;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static synthetic c(Ljava/lang/Object;Lum/c;)Z
    .locals 0

    invoke-static {p1, p0}, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->removeNonFilteredWidget$lambda$5$lambda$4(Lum/c;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private final checkWidgetWithFilteredComponent(Lcom/honeyspace/ui/common/widget/WidgetListData;Ljava/util/List;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/ui/common/widget/WidgetListData;",
            "Ljava/util/List<",
            "Lcom/honeyspace/sdk/source/entity/ComponentKey;",
            ">;)Z"
        }
    .end annotation

    instance-of p0, p2, Ljava/util/Collection;

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    invoke-interface {p2}, Ljava/util/Collection;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/widget/WidgetListData;->getComponentKey()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-static {p2, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    const/4 v0, 0x1

    :cond_2
    :goto_0
    return v0
.end method

.method private final createShortcutData(Ljava/util/List;)Ljava/util/ArrayList;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Landroid/content/pm/LauncherActivityInfo;",
            ">;)",
            "Ljava/util/ArrayList<",
            "Lcom/honeyspace/ui/common/widget/ShortcutData;",
            ">;"
        }
    .end annotation

    new-instance p0, Ljava/util/ArrayList;

    const/16 v0, 0xa

    invoke-static {p1, v0}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v0

    invoke-direct {p0, v0}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Landroid/content/pm/LauncherActivityInfo;

    new-instance v0, Lcom/honeyspace/ui/common/widget/ShortcutData;

    invoke-virtual {v2}, Landroid/content/pm/LauncherActivityInfo;->getLabel()Ljava/lang/CharSequence;

    move-result-object v3

    const-string v1, "it.label"

    invoke-static {v3, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v4, 0x0

    const/4 v5, 0x4

    const/4 v6, 0x0

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lcom/honeyspace/ui/common/widget/ShortcutData;-><init>(Landroid/content/pm/LauncherActivityInfo;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILkotlin/jvm/internal/f;)V

    invoke-interface {p0, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object p1
.end method

.method private final createWidgetData(Ljava/util/List;)Ljava/util/ArrayList;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Landroid/appwidget/AppWidgetProviderInfo;",
            ">;)",
            "Ljava/util/ArrayList<",
            "Lcom/honeyspace/ui/common/widget/WidgetData;",
            ">;"
        }
    .end annotation

    invoke-static {p1}, Lnm/m;->G0(Ljava/lang/Iterable;)Ljava/util/ArrayList;

    move-result-object p0

    new-instance p1, Ljava/util/ArrayList;

    const/16 v0, 0xa

    invoke-static {p0, v0}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v0

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/appwidget/AppWidgetProviderInfo;

    new-instance v1, Lcom/honeyspace/ui/common/widget/WidgetData;

    invoke-direct {v1, v0}, Lcom/honeyspace/ui/common/widget/WidgetData;-><init>(Landroid/appwidget/AppWidgetProviderInfo;)V

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object p0
.end method

.method private final getAllWidgetsData(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 21
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/n;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    instance-of v2, v1, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$getAllWidgetsData$1;

    if-eqz v2, :cond_0

    move-object v2, v1

    check-cast v2, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$getAllWidgetsData$1;

    iget v3, v2, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$getAllWidgetsData$1;->label:I

    const/high16 v4, -0x80000000

    and-int v5, v3, v4

    if-eqz v5, :cond_0

    sub-int/2addr v3, v4

    iput v3, v2, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$getAllWidgetsData$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v2, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$getAllWidgetsData$1;

    invoke-direct {v2, v0, v1}, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$getAllWidgetsData$1;-><init>(Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object v1, v2, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$getAllWidgetsData$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v3

    iget v4, v2, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$getAllWidgetsData$1;->label:I

    const/4 v5, 0x0

    const/4 v6, 0x1

    const/4 v7, 0x2

    const/4 v8, 0x3

    const/4 v9, 0x4

    if-eqz v4, :cond_5

    if-eq v4, v6, :cond_4

    if-eq v4, v7, :cond_3

    if-eq v4, v8, :cond_2

    if-ne v4, v9, :cond_1

    iget-object v0, v2, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$getAllWidgetsData$1;->L$5:Ljava/lang/Object;

    check-cast v0, Ljava/lang/CharSequence;

    iget-object v4, v2, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$getAllWidgetsData$1;->L$4:Ljava/lang/Object;

    check-cast v4, Ljava/util/ArrayList;

    iget-object v6, v2, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$getAllWidgetsData$1;->L$3:Ljava/lang/Object;

    check-cast v6, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iget-object v7, v2, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$getAllWidgetsData$1;->L$2:Ljava/lang/Object;

    check-cast v7, Ljava/util/Map$Entry;

    iget-object v10, v2, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$getAllWidgetsData$1;->L$1:Ljava/lang/Object;

    check-cast v10, Ljava/util/Iterator;

    iget-object v11, v2, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$getAllWidgetsData$1;->L$0:Ljava/lang/Object;

    check-cast v11, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;

    invoke-static {v1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_8

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    iget-object v0, v2, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$getAllWidgetsData$1;->L$4:Ljava/lang/Object;

    check-cast v0, Ljava/util/ArrayList;

    iget-object v4, v2, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$getAllWidgetsData$1;->L$3:Ljava/lang/Object;

    check-cast v4, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iget-object v6, v2, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$getAllWidgetsData$1;->L$2:Ljava/lang/Object;

    check-cast v6, Ljava/util/Map$Entry;

    iget-object v7, v2, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$getAllWidgetsData$1;->L$1:Ljava/lang/Object;

    check-cast v7, Ljava/util/Iterator;

    iget-object v10, v2, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$getAllWidgetsData$1;->L$0:Ljava/lang/Object;

    check-cast v10, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;

    invoke-static {v1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v11, v10

    move-object v10, v7

    move-object v7, v6

    move-object v6, v4

    move-object v4, v0

    goto/16 :goto_7

    :cond_3
    iget-object v0, v2, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$getAllWidgetsData$1;->L$6:Ljava/lang/Object;

    check-cast v0, Ljava/lang/CharSequence;

    iget-object v4, v2, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$getAllWidgetsData$1;->L$5:Ljava/lang/Object;

    check-cast v4, Ljava/util/ArrayList;

    iget-object v10, v2, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$getAllWidgetsData$1;->L$4:Ljava/lang/Object;

    check-cast v10, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iget-object v11, v2, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$getAllWidgetsData$1;->L$3:Ljava/lang/Object;

    check-cast v11, Ljava/util/Map$Entry;

    iget-object v12, v2, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$getAllWidgetsData$1;->L$2:Ljava/lang/Object;

    check-cast v12, Ljava/util/Iterator;

    iget-object v13, v2, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$getAllWidgetsData$1;->L$1:Ljava/lang/Object;

    check-cast v13, Ljava/util/Map;

    iget-object v14, v2, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$getAllWidgetsData$1;->L$0:Ljava/lang/Object;

    check-cast v14, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;

    invoke-static {v1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v15, v4

    move-object/from16 v17, v13

    move-object v4, v3

    move-object v13, v10

    move-object v3, v2

    move-object v2, v12

    move-object v12, v0

    move-object v0, v14

    goto/16 :goto_4

    :cond_4
    iget-object v0, v2, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$getAllWidgetsData$1;->L$5:Ljava/lang/Object;

    check-cast v0, Ljava/util/ArrayList;

    iget-object v4, v2, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$getAllWidgetsData$1;->L$4:Ljava/lang/Object;

    check-cast v4, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iget-object v10, v2, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$getAllWidgetsData$1;->L$3:Ljava/lang/Object;

    check-cast v10, Ljava/util/Map$Entry;

    iget-object v11, v2, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$getAllWidgetsData$1;->L$2:Ljava/lang/Object;

    check-cast v11, Ljava/util/Iterator;

    iget-object v12, v2, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$getAllWidgetsData$1;->L$1:Ljava/lang/Object;

    check-cast v12, Ljava/util/Map;

    iget-object v13, v2, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$getAllWidgetsData$1;->L$0:Ljava/lang/Object;

    check-cast v13, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;

    invoke-static {v1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object/from16 v19, v4

    move-object v4, v0

    move-object v0, v12

    move-object v12, v11

    move-object v11, v10

    move-object/from16 v10, v19

    goto/16 :goto_3

    :cond_5
    invoke-static {v1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object v1, v0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->honeySystemSource:Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-interface {v1}, Lcom/honeyspace/sdk/HoneySystemSource;->getPackageSource()Lcom/honeyspace/sdk/source/PackageSource;

    move-result-object v1

    invoke-interface {v1}, Lcom/honeyspace/sdk/source/PackageSource;->getWidgetMap()Ljava/util/Map;

    move-result-object v1

    const-string v4, "null cannot be cast to non-null type kotlin.collections.MutableMap<com.honeyspace.sdk.source.entity.ComponentKey, kotlin.collections.MutableList<android.appwidget.AppWidgetProviderInfo>>"

    invoke-static {v1, v4}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1}, Luh/a;->e(Ljava/util/Map;)Ljava/util/Map;

    iget-object v4, v0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->honeySystemSource:Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-interface {v4}, Lcom/honeyspace/sdk/HoneySystemSource;->getPackageSource()Lcom/honeyspace/sdk/source/PackageSource;

    move-result-object v4

    invoke-interface {v4}, Lcom/honeyspace/sdk/source/PackageSource;->getShortCutMap()Ljava/util/Map;

    move-result-object v4

    new-instance v10, Ljava/util/LinkedHashMap;

    invoke-direct {v10}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-interface {v4}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_6
    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_7

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/Map$Entry;

    invoke-interface {v11}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {v12}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object v12

    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v13

    invoke-static {v12, v13}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_6

    invoke-interface {v11}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v12

    invoke-interface {v11}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v11

    invoke-interface {v10, v12, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_7
    invoke-static {v10}, Luh/a;->e(Ljava/util/Map;)Ljava/util/Map;

    sget-object v4, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v4}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_EASY_MODE_WIDGET()Z

    move-result v4

    if-nez v4, :cond_8

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->removeEasyModeWidget(Ljava/util/Map;)V

    :cond_8
    invoke-direct {v0, v1, v10}, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->removeWidgetIfAppIsHidden(Ljava/util/Map;Ljava/util/Map;)V

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    iget-object v11, v0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->allWidgetData:Ljava/util/ArrayList;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iput-object v0, v2, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$getAllWidgetsData$1;->L$0:Ljava/lang/Object;

    iput-object v10, v2, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$getAllWidgetsData$1;->L$1:Ljava/lang/Object;

    iput-object v1, v2, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$getAllWidgetsData$1;->L$2:Ljava/lang/Object;

    iput-object v4, v2, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$getAllWidgetsData$1;->L$3:Ljava/lang/Object;

    iput-object v12, v2, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$getAllWidgetsData$1;->L$4:Ljava/lang/Object;

    iput-object v11, v2, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$getAllWidgetsData$1;->L$5:Ljava/lang/Object;

    iput-object v5, v2, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$getAllWidgetsData$1;->L$6:Ljava/lang/Object;

    iput v6, v2, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$getAllWidgetsData$1;->label:I

    invoke-direct {v0, v13, v2}, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->loadWidgetListLabel(Lcom/honeyspace/sdk/source/entity/ComponentKey;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v13

    if-ne v13, v3, :cond_9

    return-object v3

    :cond_9
    move-object/from16 v19, v13

    move-object v13, v0

    move-object v0, v10

    move-object v10, v12

    move-object v12, v1

    move-object/from16 v1, v19

    move-object/from16 v20, v11

    move-object v11, v4

    move-object/from16 v4, v20

    :goto_3
    check-cast v1, Ljava/lang/CharSequence;

    iget-object v14, v13, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->widgetSectionList:Ljava/util/ArrayList;

    invoke-interface {v11}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iput-object v13, v2, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$getAllWidgetsData$1;->L$0:Ljava/lang/Object;

    iput-object v0, v2, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$getAllWidgetsData$1;->L$1:Ljava/lang/Object;

    iput-object v12, v2, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$getAllWidgetsData$1;->L$2:Ljava/lang/Object;

    iput-object v11, v2, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$getAllWidgetsData$1;->L$3:Ljava/lang/Object;

    iput-object v10, v2, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$getAllWidgetsData$1;->L$4:Ljava/lang/Object;

    iput-object v4, v2, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$getAllWidgetsData$1;->L$5:Ljava/lang/Object;

    iput-object v1, v2, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$getAllWidgetsData$1;->L$6:Ljava/lang/Object;

    iput v7, v2, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$getAllWidgetsData$1;->label:I

    invoke-virtual {v13, v14, v15, v2}, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->loadWidgetListIcon(Ljava/util/ArrayList;Lcom/honeyspace/sdk/source/entity/ComponentKey;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v14

    if-ne v14, v3, :cond_a

    return-object v3

    :cond_a
    move-object/from16 v17, v0

    move-object v15, v4

    move-object v0, v13

    move-object v4, v3

    move-object v13, v10

    move-object v3, v2

    move-object v2, v12

    move-object v12, v1

    move-object v1, v14

    :goto_4
    check-cast v1, Landroid/graphics/drawable/Drawable;

    invoke-interface {v11}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/util/List;

    invoke-direct {v0, v10}, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->createWidgetData(Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object v14

    new-instance v16, Ljava/util/ArrayList;

    invoke-direct/range {v16 .. v16}, Ljava/util/ArrayList;-><init>()V

    const/16 v18, 0x0

    new-instance v11, Lcom/honeyspace/ui/common/widget/WidgetListData;

    move-object v10, v11

    move-object v6, v11

    move-object v11, v13

    move-object v13, v1

    move-object v1, v15

    move-object/from16 v15, v16

    move/from16 v16, v18

    invoke-direct/range {v10 .. v16}, Lcom/honeyspace/ui/common/widget/WidgetListData;-><init>(Lcom/honeyspace/sdk/source/entity/ComponentKey;Ljava/lang/CharSequence;Landroid/graphics/drawable/Drawable;Ljava/util/ArrayList;Ljava/util/ArrayList;I)V

    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object v1, v2

    move-object v2, v3

    move-object v3, v4

    move-object/from16 v10, v17

    const/4 v6, 0x1

    goto/16 :goto_2

    :cond_b
    invoke-interface {v10}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_5
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_11

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    iget-object v6, v0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->allWidgetData:Ljava/util/ArrayList;

    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_c
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_d

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    move-object v10, v7

    check-cast v10, Lcom/honeyspace/ui/common/widget/WidgetListData;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v11

    invoke-virtual {v10}, Lcom/honeyspace/ui/common/widget/WidgetListData;->getComponentKey()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v10

    invoke-static {v11, v10}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_c

    goto :goto_6

    :cond_d
    move-object v7, v5

    :goto_6
    check-cast v7, Lcom/honeyspace/ui/common/widget/WidgetListData;

    if-eqz v7, :cond_e

    invoke-virtual {v7}, Lcom/honeyspace/ui/common/widget/WidgetListData;->getShortcutData()Ljava/util/ArrayList;

    move-result-object v6

    if-eqz v6, :cond_e

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-direct {v0, v4}, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->createShortcutData(Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v6, v4}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto :goto_5

    :cond_e
    iget-object v6, v0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->allWidgetData:Ljava/util/ArrayList;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iput-object v0, v2, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$getAllWidgetsData$1;->L$0:Ljava/lang/Object;

    iput-object v1, v2, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$getAllWidgetsData$1;->L$1:Ljava/lang/Object;

    iput-object v4, v2, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$getAllWidgetsData$1;->L$2:Ljava/lang/Object;

    iput-object v7, v2, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$getAllWidgetsData$1;->L$3:Ljava/lang/Object;

    iput-object v6, v2, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$getAllWidgetsData$1;->L$4:Ljava/lang/Object;

    iput-object v5, v2, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$getAllWidgetsData$1;->L$5:Ljava/lang/Object;

    iput-object v5, v2, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$getAllWidgetsData$1;->L$6:Ljava/lang/Object;

    iput v8, v2, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$getAllWidgetsData$1;->label:I

    invoke-direct {v0, v10, v2}, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->loadWidgetListLabel(Lcom/honeyspace/sdk/source/entity/ComponentKey;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v10

    if-ne v10, v3, :cond_f

    return-object v3

    :cond_f
    move-object v11, v0

    move-object/from16 v19, v10

    move-object v10, v1

    move-object/from16 v1, v19

    move-object/from16 v20, v7

    move-object v7, v4

    move-object v4, v6

    move-object/from16 v6, v20

    :goto_7
    move-object v0, v1

    check-cast v0, Ljava/lang/CharSequence;

    iget-object v1, v11, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->widgetSectionList:Ljava/util/ArrayList;

    invoke-interface {v7}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iput-object v11, v2, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$getAllWidgetsData$1;->L$0:Ljava/lang/Object;

    iput-object v10, v2, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$getAllWidgetsData$1;->L$1:Ljava/lang/Object;

    iput-object v7, v2, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$getAllWidgetsData$1;->L$2:Ljava/lang/Object;

    iput-object v6, v2, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$getAllWidgetsData$1;->L$3:Ljava/lang/Object;

    iput-object v4, v2, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$getAllWidgetsData$1;->L$4:Ljava/lang/Object;

    iput-object v0, v2, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$getAllWidgetsData$1;->L$5:Ljava/lang/Object;

    iput v9, v2, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$getAllWidgetsData$1;->label:I

    invoke-virtual {v11, v1, v12, v2}, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->loadWidgetListIcon(Ljava/util/ArrayList;Lcom/honeyspace/sdk/source/entity/ComponentKey;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v3, :cond_10

    return-object v3

    :cond_10
    :goto_8
    move-object v14, v0

    move-object v13, v6

    move-object v0, v11

    move-object v15, v1

    check-cast v15, Landroid/graphics/drawable/Drawable;

    new-instance v16, Ljava/util/ArrayList;

    invoke-direct/range {v16 .. v16}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v7}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->createShortcutData(Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object v17

    const/16 v18, 0x0

    new-instance v1, Lcom/honeyspace/ui/common/widget/WidgetListData;

    move-object v12, v1

    invoke-direct/range {v12 .. v18}, Lcom/honeyspace/ui/common/widget/WidgetListData;-><init>(Lcom/honeyspace/sdk/source/entity/ComponentKey;Ljava/lang/CharSequence;Landroid/graphics/drawable/Drawable;Ljava/util/ArrayList;Ljava/util/ArrayList;I)V

    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object v1, v10

    goto/16 :goto_5

    :cond_11
    sget-object v0, Lmm/n;->a:Lmm/n;

    return-object v0
.end method

.method private final getFilteredWidgetsByContent(Ljava/lang/String;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/honeyspace/ui/common/widget/WidgetListData;",
            ">;"
        }
    .end annotation

    if-nez p1, :cond_0

    sget-object p0, Lnm/o;->e:Lnm/o;

    goto :goto_2

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->allWidgetData:Ljava/util/ArrayList;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lcom/honeyspace/ui/common/widget/WidgetListData;

    invoke-direct {p0, v3}, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->isFiltered(Lcom/honeyspace/ui/common/widget/WidgetListData;)Z

    move-result v4

    if-nez v4, :cond_3

    invoke-direct {p0, v3, p1}, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->isWidgetMatching(Lcom/honeyspace/ui/common/widget/WidgetListData;Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_2

    invoke-direct {p0, v3, p1}, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->isShortcutMatching(Lcom/honeyspace/ui/common/widget/WidgetListData;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    :cond_2
    const/4 v3, 0x1

    goto :goto_1

    :cond_3
    const/4 v3, 0x0

    :goto_1
    if-eqz v3, :cond_1

    invoke-interface {v1, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_4
    move-object p0, v1

    :goto_2
    return-object p0
.end method

.method private final getFilteredWidgetsByTitle(Ljava/lang/String;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/honeyspace/ui/common/widget/WidgetListData;",
            ">;"
        }
    .end annotation

    if-nez p1, :cond_0

    sget-object p0, Lnm/o;->e:Lnm/o;

    goto :goto_1

    :cond_0
    iget-object p0, p0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->allWidgetData:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lcom/honeyspace/ui/common/widget/WidgetListData;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/widget/WidgetListData;->getLabel()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    const-string v4, "this as java.lang.String).toLowerCase(Locale.ROOT)"

    invoke-static {v2, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v4, 0x0

    invoke-static {v2, v3, v4}, Ldn/n;->h0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    move-object p0, v0

    :goto_1
    return-object p0
.end method

.method private final getHoneyDataSource()Lcom/honeyspace/sdk/database/HoneyDataSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->honeyDataSource$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/database/HoneyDataSource;

    return-object p0
.end method

.method private final getLiveIcon(Lcom/honeyspace/sdk/source/entity/ComponentKey;)Landroid/graphics/drawable/Drawable;
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object p1

    const/16 v1, 0x80

    invoke-virtual {v0, p1, v1}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object p1

    iget-object p0, p0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->context:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/content/pm/PackageItemInfo;->loadUnbadgedIcon(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    const-string p1, "appInfo.loadUnbadgedIcon(context.packageManager)"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method private static final getSearchedWidgets$lambda$1(Lum/e;Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 1

    const-string v0, "$tmp0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p0, p1, p2}, Lum/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method private final isFiltered(Lcom/honeyspace/ui/common/widget/WidgetListData;)Z
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->filteredEntries:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private final isShortcutMatching(Lcom/honeyspace/ui/common/widget/WidgetListData;Ljava/lang/String;)Z
    .locals 4

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/widget/WidgetListData;->getShortcutData()Ljava/util/ArrayList;

    move-result-object p0

    instance-of p1, p0, Ljava/util/Collection;

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    invoke-interface {p0}, Ljava/util/Collection;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/ui/common/widget/ShortcutData;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/widget/BaseData;->getLabel()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string v2, "this as java.lang.String).toLowerCase(Locale.ROOT)"

    invoke-static {p1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1, v1, v0}, Ldn/n;->h0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 v0, 0x1

    :cond_2
    :goto_0
    return v0
.end method

.method private final isWidgetMatching(Lcom/honeyspace/ui/common/widget/WidgetListData;Ljava/lang/String;)Z
    .locals 6

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/widget/WidgetListData;->getWidgetData()Ljava/util/ArrayList;

    move-result-object p1

    instance-of v0, p1, Ljava/util/Collection;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/common/widget/WidgetData;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/widget/BaseData;->getLabel()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    const/4 v3, 0x1

    if-nez v2, :cond_2

    move v2, v3

    goto :goto_0

    :cond_2
    move v2, v1

    :goto_0
    if-eqz v2, :cond_3

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/widget/WidgetData;->getProviderInfo()Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object v2

    iget-object v4, p0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->context:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/appwidget/AppWidgetProviderInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/String;

    move-result-object v2

    const-string v4, "it.providerInfo.loadLabel(context.packageManager)"

    invoke-static {v2, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Lcom/honeyspace/ui/common/widget/BaseData;->setLabel(Ljava/lang/CharSequence;)V

    :cond_3
    invoke-virtual {v0}, Lcom/honeyspace/ui/common/widget/BaseData;->getLabel()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v4, "this as java.lang.String).toLowerCase(Locale.ROOT)"

    invoke-static {v0, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0, v2, v1}, Ldn/n;->h0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_1

    move v1, v3

    :cond_4
    :goto_1
    return v1
.end method

.method private final loadWidgetListLabel(Lcom/honeyspace/sdk/source/entity/ComponentKey;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/sdk/source/entity/ComponentKey;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/lang/CharSequence;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p2, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$loadWidgetListLabel$1;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$loadWidgetListLabel$1;

    iget v1, v0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$loadWidgetListLabel$1;->label:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$loadWidgetListLabel$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$loadWidgetListLabel$1;

    invoke-direct {v0, p0, p2}, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$loadWidgetListLabel$1;-><init>(Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p2, v0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$loadWidgetListLabel$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$loadWidgetListLabel$1;->label:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_2

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p2, p0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->widgetSectionList:Ljava/util/ArrayList;

    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_3
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$ConvertWidgetListData;

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$ConvertWidgetListData;->getComponent()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    goto :goto_1

    :cond_4
    const/4 v2, 0x0

    :goto_1
    check-cast v2, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$ConvertWidgetListData;

    if-eqz v2, :cond_5

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$ConvertWidgetListData;->getLabel()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_5
    iget-object p2, p0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->honeySystemSource:Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-interface {p2}, Lcom/honeyspace/sdk/HoneySystemSource;->getIconSource()Lcom/honeyspace/sdk/source/IconSource;

    move-result-object p2

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object p1

    invoke-interface {p2, v2, p1}, Lcom/honeyspace/sdk/source/IconSource;->getPackageKey(Ljava/lang/String;Landroid/os/UserHandle;)Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object p1

    iget-object p0, p0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->honeySystemSource:Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-interface {p0}, Lcom/honeyspace/sdk/HoneySystemSource;->getIconSource()Lcom/honeyspace/sdk/source/IconSource;

    move-result-object p0

    iput v3, v0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$loadWidgetListLabel$1;->label:I

    invoke-interface {p0, p1, v3, v0}, Lcom/honeyspace/sdk/source/IconSource;->getAppIconAndLabel(Lcom/honeyspace/sdk/source/entity/ComponentKey;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v1, :cond_6

    return-object v1

    :cond_6
    :goto_2
    check-cast p2, Lcom/honeyspace/sdk/source/entity/IconAndLabel;

    if-eqz p2, :cond_7

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/IconAndLabel;->getLabel()Ljava/lang/CharSequence;

    move-result-object p0

    if-eqz p0, :cond_7

    goto :goto_3

    :cond_7
    const-string p0, ""

    :goto_3
    return-object p0
.end method

.method private final removeEasyModeWidget(Ljava/util/Map;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Lcom/honeyspace/sdk/source/entity/ComponentKey;",
            "Ljava/util/List<",
            "Landroid/appwidget/AppWidgetProviderInfo;",
            ">;>;)V"
        }
    .end annotation

    new-instance p0, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    new-instance v0, Landroid/content/ComponentName;

    const-string v1, "com.sec.android.app.launcher"

    const-string v2, "com.sec.android.app.launcher."

    invoke-direct {v0, v1, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v1

    const-string v2, "myUserHandle()"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v0, v1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;-><init>(Landroid/content/ComponentName;Landroid/os/UserHandle;)V

    invoke-interface {p1, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private final removeNonFilteredWidget(Ljava/lang/String;)V
    .locals 7

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->filteredEntries:Ljava/util/ArrayList;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Lcom/honeyspace/ui/common/widget/WidgetListData;

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/widget/WidgetListData;->getLabel()Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    const-string v6, "this as java.lang.String).toLowerCase(Locale.ROOT)"

    invoke-static {v4, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v4, v5, v3}, Ldn/n;->h0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v3

    if-nez v3, :cond_1

    invoke-interface {v1, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/widget/WidgetListData;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/widget/WidgetListData;->getWidgetData()Ljava/util/ArrayList;

    move-result-object v2

    new-instance v4, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$removeNonFilteredWidget$2$1;

    invoke-direct {v4, p0, p1}, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$removeNonFilteredWidget$2$1;-><init>(Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;Ljava/lang/String;)V

    new-instance v5, Lcom/honeyspace/ui/common/widget/d;

    invoke-direct {v5, v3, v4}, Lcom/honeyspace/ui/common/widget/d;-><init>(ILum/c;)V

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->removeIf(Ljava/util/function/Predicate;)Z

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/widget/WidgetListData;->getShortcutData()Ljava/util/ArrayList;

    move-result-object v1

    new-instance v2, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$removeNonFilteredWidget$2$2;

    invoke-direct {v2, p1}, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$removeNonFilteredWidget$2$2;-><init>(Ljava/lang/String;)V

    new-instance v4, Lcom/honeyspace/ui/common/widget/d;

    const/4 v5, 0x1

    invoke-direct {v4, v5, v2}, Lcom/honeyspace/ui/common/widget/d;-><init>(ILum/c;)V

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->removeIf(Ljava/util/function/Predicate;)Z

    goto :goto_1

    :cond_3
    return-void
.end method

.method private static final removeNonFilteredWidget$lambda$5$lambda$3(Lum/c;Ljava/lang/Object;)Z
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

.method private static final removeNonFilteredWidget$lambda$5$lambda$4(Lum/c;Ljava/lang/Object;)Z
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

.method private final removeWidgetIfAppIsHidden(Ljava/util/Map;Ljava/util/Map;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Lcom/honeyspace/sdk/source/entity/ComponentKey;",
            "Ljava/util/List<",
            "Landroid/appwidget/AppWidgetProviderInfo;",
            ">;>;",
            "Ljava/util/Map<",
            "Lcom/honeyspace/sdk/source/entity/ComponentKey;",
            "Ljava/util/List<",
            "Landroid/content/pm/LauncherActivityInfo;",
            ">;>;)V"
        }
    .end annotation

    invoke-direct {p0}, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->getHoneyDataSource()Lcom/honeyspace/sdk/database/HoneyDataSource;

    move-result-object p0

    invoke-interface {p0}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHiddenAppList()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/database/entity/ItemData;->getComponent()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "/"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldn/n;->D0(Ljava/lang/CharSequence;[Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    new-instance v1, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    new-instance v2, Landroid/content/ComponentName;

    const-string v3, "."

    invoke-static {v0, v3}, Lcom/honeyspace/ui/common/parser/a;->j(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v0, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v0

    const-string v3, "myUserHandle()"

    invoke-static {v0, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v1, v2, v0}, Lcom/honeyspace/sdk/source/entity/ComponentKey;-><init>(Landroid/content/ComponentName;Landroid/os/UserHandle;)V

    invoke-interface {p1, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-interface {p2, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public final compareLabel(Lcom/honeyspace/ui/common/widget/WidgetListData;Lcom/honeyspace/ui/common/widget/WidgetListData;)I
    .locals 0

    const-string p0, "source"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "target"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {}, Ljava/text/Collator;->getInstance()Ljava/text/Collator;

    move-result-object p0

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/widget/WidgetListData;->getLabel()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/widget/WidgetListData;->getLabel()Ljava/lang/CharSequence;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Ljava/text/Collator;->compare(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public final getConvertWidgetData(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$ConvertWidgetListData;
    .locals 6

    const-string v0, "drawable"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "label"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "packageName"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$ConvertWidgetListData;

    iget-object v1, p0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    iget-object v2, p0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->context:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {p1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    const-string v4, "this as java.lang.String).substring(startIndex)"

    invoke-static {p1, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    const/4 v5, 0x0

    invoke-virtual {v2, p1, v5}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    const/16 v2, 0x10

    invoke-virtual {v1, p1, v2}, Landroid/content/pm/PackageManager;->semGetDrawableForIconTray(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    const-string v1, "context.packageManager.s\u2026SK_SQUIRCLE\n            )"

    invoke-static {p1, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->context:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p2, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    new-array v1, v3, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v5, v1, v2

    invoke-virtual {p0, p2, v1}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const-string p2, "context.resources.getStr\u2026       null\n            )"

    invoke-static {p0, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v0, p1, p0, p3}, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$ConvertWidgetListData;-><init>(Landroid/graphics/drawable/Drawable;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public final getSearchResultsByBixby(Ljava/lang/String;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/honeyspace/ui/common/widget/WidgetListData;",
            ">;"
        }
    .end annotation

    const-string v0, "component searched by bixby : "

    if-eqz p1, :cond_3

    :try_start_0
    sget-object v1, Lcom/honeyspace/common/utils/BixbySearchUtils;->INSTANCE:Lcom/honeyspace/common/utils/BixbySearchUtils;

    iget-object v2, p0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->context:Landroid/content/Context;

    invoke-virtual {v1, v2, p1}, Lcom/honeyspace/common/utils/BixbySearchUtils;->getSearchResult(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    if-nez p1, :cond_0

    goto :goto_1

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->allWidgetData:Ljava/util/ArrayList;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lcom/honeyspace/ui/common/widget/WidgetListData;

    invoke-direct {p0, v3, p1}, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->checkWidgetWithFilteredComponent(Lcom/honeyspace/ui/common/widget/WidgetListData;Ljava/util/List;)Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v1, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    return-object v1

    :cond_3
    :goto_1
    sget-object p0, Lnm/o;->e:Lnm/o;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Not support Finder Search"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final getSearchedWidgets(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/util/List<",
            "Lcom/honeyspace/ui/common/widget/WidgetListData;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p2, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$getSearchedWidgets$1;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$getSearchedWidgets$1;

    iget v1, v0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$getSearchedWidgets$1;->label:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$getSearchedWidgets$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$getSearchedWidgets$1;

    invoke-direct {v0, p0, p2}, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$getSearchedWidgets$1;-><init>(Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p2, v0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$getSearchedWidgets$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$getSearchedWidgets$1;->label:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-object p0, v0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$getSearchedWidgets$1;->L$1:Ljava/lang/Object;

    move-object p1, p0

    check-cast p1, Ljava/lang/String;

    iget-object p0, v0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$getSearchedWidgets$1;->L$0:Ljava/lang/Object;

    check-cast p0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;

    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_3

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p2, p0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    sget-object v2, Lcom/honeyspace/sdk/GlobalSettingKeys;->INSTANCE:Lcom/honeyspace/sdk/GlobalSettingKeys;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getMINIMAL_BATTERY_USE()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v2

    invoke-interface {p2, v2}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p2

    invoke-interface {p2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    if-nez p2, :cond_3

    goto :goto_1

    :cond_3
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    if-ne p2, v3, :cond_4

    const-string p1, "widgets search disabled in Maximum Power Saving Mode"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0

    :cond_4
    :goto_1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->parseConvertWidget()Ljava/util/ArrayList;

    move-result-object p2

    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_2
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$ParseConvertWidget;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$ParseConvertWidget;->getDrawable()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$ParseConvertWidget;->getLabel()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$ParseConvertWidget;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v4, v5, v2}, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->addConvertWidget(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    goto :goto_2

    :cond_5
    iput-object p0, v0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$getSearchedWidgets$1;->L$0:Ljava/lang/Object;

    iput-object p1, v0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$getSearchedWidgets$1;->L$1:Ljava/lang/Object;

    iput v3, v0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$getSearchedWidgets$1;->label:I

    invoke-direct {p0, v0}, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->getAllWidgetsData(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v1, :cond_6

    return-object v1

    :cond_6
    :goto_3
    iget-object p2, p0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->filteredEntries:Ljava/util/ArrayList;

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->getFilteredWidgetsByTitle(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    iget-object p2, p0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->filteredEntries:Ljava/util/ArrayList;

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->getFilteredWidgetsByContent(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->removeNonFilteredWidget(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->filteredEntries:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "total filtered search results : "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->filteredEntries:Ljava/util/ArrayList;

    new-instance p2, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$getSearchedWidgets$3;

    invoke-direct {p2, p0}, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$getSearchedWidgets$3;-><init>(Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;)V

    new-instance p0, Lcom/honeyspace/ui/common/widget/c;

    invoke-direct {p0, v3, p2}, Lcom/honeyspace/ui/common/widget/c;-><init>(ILjava/lang/Object;)V

    invoke-static {p1, p0}, Lnm/m;->R0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final loadWidgetListIcon(Ljava/util/ArrayList;Lcom/honeyspace/sdk/source/entity/ComponentKey;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$ConvertWidgetListData;",
            ">;",
            "Lcom/honeyspace/sdk/source/entity/ComponentKey;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Landroid/graphics/drawable/Drawable;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p3, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$loadWidgetListIcon$1;

    if-eqz v0, :cond_0

    move-object v0, p3

    check-cast v0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$loadWidgetListIcon$1;

    iget v1, v0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$loadWidgetListIcon$1;->label:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$loadWidgetListIcon$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$loadWidgetListIcon$1;

    invoke-direct {v0, p0, p3}, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$loadWidgetListIcon$1;-><init>(Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p3, v0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$loadWidgetListIcon$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$loadWidgetListIcon$1;->label:I

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v4, :cond_1

    iget-object p0, v0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$loadWidgetListIcon$1;->L$3:Ljava/lang/Object;

    check-cast p0, Landroid/content/Context;

    iget-object p1, v0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$loadWidgetListIcon$1;->L$2:Ljava/lang/Object;

    check-cast p1, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iget-object p2, v0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$loadWidgetListIcon$1;->L$1:Ljava/lang/Object;

    check-cast p2, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iget-object v0, v0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$loadWidgetListIcon$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;

    invoke-static {p3}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_3

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p3}, Luh/a;->l0(Ljava/lang/Object;)V

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    move-object v2, p3

    check-cast v2, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$ConvertWidgetListData;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$ConvertWidgetListData;->getComponent()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    goto :goto_1

    :cond_4
    move-object p3, v3

    :goto_1
    check-cast p3, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$ConvertWidgetListData;

    if-eqz p3, :cond_8

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object p1

    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v0

    invoke-static {p1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    invoke-virtual {p3}, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$ConvertWidgetListData;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    goto :goto_2

    :cond_5
    sget-object p1, Lcom/honeyspace/ui/common/iconview/AppShortcutBadgeCreator;->INSTANCE:Lcom/honeyspace/ui/common/iconview/AppShortcutBadgeCreator;

    iget-object p0, p0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->context:Landroid/content/Context;

    invoke-virtual {p1, p0, p2}, Lcom/honeyspace/ui/common/iconview/AppShortcutBadgeCreator;->create(Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/ComponentKey;)Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;

    move-result-object p0

    if-eqz p0, :cond_6

    invoke-virtual {p3}, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$ConvertWidgetListData;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p3}, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$ConvertWidgetListData;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-virtual {p2}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;->get(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    if-nez p0, :cond_7

    :cond_6
    invoke-virtual {p3}, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$ConvertWidgetListData;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    :cond_7
    :goto_2
    return-object p0

    :cond_8
    iget-object p1, p0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->honeySystemSource:Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-interface {p1}, Lcom/honeyspace/sdk/HoneySystemSource;->getIconSource()Lcom/honeyspace/sdk/source/IconSource;

    move-result-object p1

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object v2

    invoke-interface {p1, p3, v2}, Lcom/honeyspace/sdk/source/IconSource;->getPackageKey(Ljava/lang/String;Landroid/os/UserHandle;)Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object p1

    iget-object p3, p0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->context:Landroid/content/Context;

    sget-object v2, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->Companion:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Companion;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Companion;->isAttachable()Lum/c;

    move-result-object v2

    invoke-interface {v2, p2}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_9

    invoke-direct {p0, p2}, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->getLiveIcon(Lcom/honeyspace/sdk/source/entity/ComponentKey;)Landroid/graphics/drawable/Drawable;

    move-result-object p3

    goto :goto_5

    :cond_9
    iget-object v2, p0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->honeySystemSource:Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-interface {v2}, Lcom/honeyspace/sdk/HoneySystemSource;->getIconSource()Lcom/honeyspace/sdk/source/IconSource;

    move-result-object v2

    iput-object p0, v0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$loadWidgetListIcon$1;->L$0:Ljava/lang/Object;

    iput-object p2, v0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$loadWidgetListIcon$1;->L$1:Ljava/lang/Object;

    iput-object p1, v0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$loadWidgetListIcon$1;->L$2:Ljava/lang/Object;

    iput-object p3, v0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$loadWidgetListIcon$1;->L$3:Ljava/lang/Object;

    iput v4, v0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$loadWidgetListIcon$1;->label:I

    invoke-interface {v2, p1, v4, v0}, Lcom/honeyspace/sdk/source/IconSource;->getAppIconAndLabel(Lcom/honeyspace/sdk/source/entity/ComponentKey;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v1, :cond_a

    return-object v1

    :cond_a
    move-object v6, v0

    move-object v0, p0

    move-object p0, p3

    move-object p3, v6

    :goto_3
    check-cast p3, Lcom/honeyspace/sdk/source/entity/IconAndLabel;

    if-eqz p3, :cond_b

    invoke-virtual {p3}, Lcom/honeyspace/sdk/source/entity/IconAndLabel;->getIcon()Landroid/graphics/Bitmap;

    move-result-object p3

    if-eqz p3, :cond_b

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const-string v1, "it.resources"

    invoke-static {p0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Landroid/graphics/drawable/BitmapDrawable;

    invoke-direct {v1, p0, p3}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    move-object p3, v1

    goto :goto_4

    :cond_b
    move-object p3, v3

    :goto_4
    move-object p0, v0

    :goto_5
    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object p2

    invoke-virtual {p2}, Landroid/os/UserHandle;->semGetIdentifier()I

    move-result p2

    invoke-static {}, Landroid/os/UserHandle;->semGetMyUserId()I

    move-result v0

    if-ne p2, v0, :cond_c

    return-object p3

    :cond_c
    iget-object p0, p0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->context:Landroid/content/Context;

    sget-object p2, Lcom/honeyspace/ui/common/iconview/AppShortcutBadgeCreator;->INSTANCE:Lcom/honeyspace/ui/common/iconview/AppShortcutBadgeCreator;

    invoke-virtual {p2, p0, p1}, Lcom/honeyspace/ui/common/iconview/AppShortcutBadgeCreator;->create(Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/ComponentKey;)Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;

    move-result-object p0

    if-eqz p3, :cond_f

    if-eqz p0, :cond_e

    invoke-virtual {p3}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result p1

    invoke-virtual {p0, p3, p1}, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;->get(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    if-nez p0, :cond_d

    goto :goto_6

    :cond_d
    move-object v3, p0

    goto :goto_7

    :cond_e
    :goto_6
    move-object v3, p3

    :cond_f
    :goto_7
    return-object v3
.end method

.method public final parseConvertWidget()Ljava/util/ArrayList;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$ParseConvertWidget;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object p0, p0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;->context:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    sget v1, Lcom/honeyspace/ui/common/R$xml;->widget_sections:I

    invoke-virtual {p0, v1}, Landroid/content/res/Resources;->getXml(I)Landroid/content/res/XmlResourceParser;

    move-result-object p0

    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v1

    :cond_0
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v2

    const/4 v3, 0x1

    const/4 v4, 0x2

    if-eq v2, v4, :cond_1

    if-ne v2, v3, :cond_0

    :cond_1
    :goto_0
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v2

    const/4 v5, 0x3

    if-ne v2, v5, :cond_2

    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v5

    if-le v5, v1, :cond_4

    :cond_2
    if-eq v2, v3, :cond_4

    if-eq v2, v4, :cond_3

    goto :goto_0

    :cond_3
    new-instance v2, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$ParseConvertWidget;

    const/4 v5, 0x0

    invoke-interface {p0, v5}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v5

    const-string v6, "parser.getAttributeValue(0)"

    invoke-static {v5, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p0, v3}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v6

    const-string v7, "parser.getAttributeValue(1)"

    invoke-static {v6, v7}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p0, v4}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v7

    const-string v8, "parser.getAttributeValue(2)"

    invoke-static {v7, v8}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v2, v5, v6, v7}, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$ParseConvertWidget;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_4
    return-object v0
.end method
