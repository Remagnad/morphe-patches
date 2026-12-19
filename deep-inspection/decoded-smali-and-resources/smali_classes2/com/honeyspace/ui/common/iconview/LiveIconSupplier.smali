.class public final Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/ui/common/iconview/IconSupplier;
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Companion;,
        Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Icon;,
        Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$LiveIconKey;,
        Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Companion;

.field private static final MINUTE_MILLIS:J = 0xea60L

.field private static final SECOND_MILLIS:J = 0x3e8L

.field private static final TAG:Ljava/lang/String; = "LiveIconSupplier"

.field private static final icons:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$LiveIconKey;",
            "Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Icon;",
            ">;"
        }
    .end annotation
.end field

.field private static final isAttachable:Lum/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/c;"
        }
    .end annotation
.end field

.field private static timer:Lkotlinx/coroutines/Job;

.field private static final updateEvent:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/time/LocalDateTime;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final appItem:Lcom/honeyspace/sdk/source/entity/AppItem;

.field private lastUpdatedTime:Ljava/lang/String;

.field private localIcon:Landroid/graphics/drawable/Drawable;

.field private final tag:Ljava/lang/String;

.field private final type:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;

.field private updateJob:Lkotlinx/coroutines/Job;

.field private final view:Lcom/honeyspace/ui/common/iconview/IconView;

.field private final viewAttachedListener:Landroid/view/View$OnAttachStateChangeListener;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->Companion:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Companion;

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sput-object v0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->icons:Ljava/util/Map;

    invoke-static {}, Ljava/time/LocalDateTime;->now()Ljava/time/LocalDateTime;

    move-result-object v0

    invoke-static {v0}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->updateEvent:Lkotlinx/coroutines/flow/MutableStateFlow;

    sget-object v0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Companion$isAttachable$1;->INSTANCE:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Companion$isAttachable$1;

    sput-object v0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->isAttachable:Lum/c;

    return-void
.end method

.method public constructor <init>(Lcom/honeyspace/ui/common/iconview/IconView;Lcom/honeyspace/sdk/source/entity/AppItem;)V
    .locals 2

    const-string v0, "view"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "appItem"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->view:Lcom/honeyspace/ui/common/iconview/IconView;

    iput-object p2, p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->appItem:Lcom/honeyspace/sdk/source/entity/AppItem;

    const-string v0, "LiveIconSupplier"

    iput-object v0, p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->tag:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->lastUpdatedTime:Ljava/lang/String;

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.sec.android.app.clockpackage"

    invoke-static {v0, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object p2, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;->CLOCK:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;

    goto :goto_0

    :cond_0
    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object p2

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object p2

    const-string v0, "com.samsung.android.calendar"

    invoke-static {p2, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    sget-object p2, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;->CALENDAR:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;

    goto :goto_0

    :cond_1
    sget-object p2, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;->NONE:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;

    :goto_0
    iput-object p2, p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->type:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;

    new-instance p2, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$1;

    invoke-direct {p2, p0}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$1;-><init>(Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;)V

    iput-object p2, p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->viewAttachedListener:Landroid/view/View$OnAttachStateChangeListener;

    invoke-virtual {p1, p2}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    return-void
.end method

.method public static final synthetic access$getAppItem$p(Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;)Lcom/honeyspace/sdk/source/entity/AppItem;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->appItem:Lcom/honeyspace/sdk/source/entity/AppItem;

    return-object p0
.end method

.method public static final synthetic access$getIcons$cp()Ljava/util/Map;
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->icons:Ljava/util/Map;

    return-object v0
.end method

.method public static final synthetic access$getLastUpdatedTime$p(Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->lastUpdatedTime:Ljava/lang/String;

    return-object p0
.end method

.method public static final synthetic access$getTimer$cp()Lkotlinx/coroutines/Job;
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->timer:Lkotlinx/coroutines/Job;

    return-object v0
.end method

.method public static final synthetic access$getType$p(Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;)Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->type:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;

    return-object p0
.end method

.method public static final synthetic access$getUpdateEvent$cp()Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->updateEvent:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object v0
.end method

.method public static final synthetic access$getUpdateJob$p(Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;)Lkotlinx/coroutines/Job;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->updateJob:Lkotlinx/coroutines/Job;

    return-object p0
.end method

.method public static final synthetic access$getView$p(Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;)Lcom/honeyspace/ui/common/iconview/IconView;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->view:Lcom/honeyspace/ui/common/iconview/IconView;

    return-object p0
.end method

.method public static final synthetic access$isAttachable$cp()Lum/c;
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->isAttachable:Lum/c;

    return-object v0
.end method

.method public static final synthetic access$setTimer$cp(Lkotlinx/coroutines/Job;)V
    .locals 0

    sput-object p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->timer:Lkotlinx/coroutines/Job;

    return-void
.end method

.method public static final synthetic access$setUpdateJob$p(Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;Lkotlinx/coroutines/Job;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->updateJob:Lkotlinx/coroutines/Job;

    return-void
.end method

.method public static final synthetic access$updateIcon(Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->updateIcon(Landroid/view/View;)V

    return-void
.end method

.method private final updateIcon(Landroid/view/View;)V
    .locals 6

    .line 2
    sget-object v0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->Companion:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Companion;

    .line 3
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "view.context.applicationContext"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    iget-object v2, p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->type:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;

    .line 5
    iget-object v3, p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->lastUpdatedTime:Ljava/lang/String;

    .line 6
    iget-object v4, p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->appItem:Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v4

    .line 7
    invoke-static {v0, v1, v2, v3, v4}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Companion;->access$updateIconsIfNeeded(Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Companion;Landroid/content/Context;Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;Ljava/lang/String;Lcom/honeyspace/sdk/source/entity/ComponentKey;)Z

    move-result v0

    .line 8
    sget-object v1, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->icons:Ljava/util/Map;

    new-instance v2, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$LiveIconKey;

    iget-object v3, p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->type:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;

    iget-object v4, p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->appItem:Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v4

    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$LiveIconKey;-><init>(Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;Landroid/os/UserHandle;)V

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Icon;

    if-eqz v1, :cond_0

    .line 9
    invoke-virtual {v1}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Icon;->getUpdatedDateTime()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->lastUpdatedTime:Ljava/lang/String;

    .line 10
    new-instance v2, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Icon;->getIcon()Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-direct {v2, p1, v1}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    iput-object v2, p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->localIcon:Landroid/graphics/drawable/Drawable;

    .line 11
    iget-object p1, p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->appItem:Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getIcon()Landroidx/lifecycle/MutableLiveData;

    move-result-object p1

    iget-object v1, p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->localIcon:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1, v1}, Landroidx/lifecycle/MutableLiveData;->postValue(Ljava/lang/Object;)V

    .line 12
    iget-object p1, p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->appItem:Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getId()I

    move-result p1

    iget-object v1, p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->type:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;

    iget-object v2, p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->lastUpdatedTime:Ljava/lang/String;

    .line 13
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "updateIcon - "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", "

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, " - "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 14
    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public clear()V
    .locals 3

    const-string v0, "clear"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->updateJob:Lkotlinx/coroutines/Job;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const/4 v2, 0x1

    invoke-static {v0, v1, v2, v1}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_0
    iput-object v1, p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->updateJob:Lkotlinx/coroutines/Job;

    iget-object v0, p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->view:Lcom/honeyspace/ui/common/iconview/IconView;

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->viewAttachedListener:Landroid/view/View$OnAttachStateChangeListener;

    invoke-virtual {v0, p0}, Landroid/view/View;->removeOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    return-void
.end method

.method public get()Landroid/graphics/drawable/Drawable;
    .locals 9

    .line 2
    iget-object v0, p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->type:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;

    sget-object v1, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;->NONE:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;

    const/4 v2, 0x0

    if-eq v0, v1, :cond_3

    iget-object v0, p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->appItem:Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/AppItem;->getIconState()Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/sdk/source/entity/IconState;->NONE:Lcom/honeyspace/sdk/source/entity/IconState;

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 3
    :cond_0
    iget-object v0, p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->type:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;->formatter()Ljava/time/format/DateTimeFormatter;

    move-result-object v0

    invoke-static {}, Ljava/time/LocalDateTime;->now()Ljava/time/LocalDateTime;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/time/format/DateTimeFormatter;->format(Ljava/time/temporal/TemporalAccessor;)Ljava/lang/String;

    move-result-object v0

    .line 4
    iget-object v1, p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->lastUpdatedTime:Ljava/lang/String;

    invoke-static {v1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->localIcon:Landroid/graphics/drawable/Drawable;

    if-nez v0, :cond_2

    .line 5
    :cond_1
    iget-object v0, p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->view:Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-static {v0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v3

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getDefault()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v4

    const/4 v5, 0x0

    new-instance v6, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$get$1;

    invoke-direct {v6, p0, v2}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$get$1;-><init>(Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;Lkotlin/coroutines/Continuation;)V

    const/4 v7, 0x2

    const/4 v8, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 6
    :cond_2
    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->localIcon:Landroid/graphics/drawable/Drawable;

    return-object p0

    :cond_3
    :goto_0
    return-object v2
.end method

.method public bridge synthetic get()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->get()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public updateIcon()V
    .locals 1

    const/4 v0, 0x0

    .line 15
    iput-object v0, p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->localIcon:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method public updateIcon(Lcom/honeyspace/sdk/source/entity/IconItem;)V
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lcom/honeyspace/ui/common/iconview/IconSupplier$DefaultImpls;->updateIcon(Lcom/honeyspace/ui/common/iconview/IconSupplier;Lcom/honeyspace/sdk/source/entity/IconItem;)V

    return-void
.end method

.method public updateIconSize(I)V
    .locals 0

    invoke-static {p0, p1}, Lcom/honeyspace/ui/common/iconview/IconSupplier$DefaultImpls;->updateIconSize(Lcom/honeyspace/ui/common/iconview/IconSupplier;I)V

    return-void
.end method
