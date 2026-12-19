.class public abstract Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter;
.super Landroidx/recyclerview/widget/k1;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/k1;",
        "Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardInterface;"
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter$Companion;

.field private static final DELAY_FOR_SCROLL_BACK_RECYCLER_VIEW:I = 0xc8

.field protected static final TYPE_VIEW_HOLDER_CONTACTS:I = 0x0

.field protected static final TYPE_VIEW_HOLDER_GALLERY:I = 0x1

.field protected static final TYPE_VIEW_HOLDER_MELON:I = 0x4

.field protected static final TYPE_VIEW_HOLDER_NETFLIX:I = 0x5


# instance fields
.field private mIsExpandedView:Z

.field private final mList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/honeyspace/search/plugin/honeyboard/BeeContent;",
            ">;"
        }
    .end annotation
.end field

.field private mPluginCallback:Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;

.field private mPluginTheme:Lcom/honeyspace/search/plugin/honeyboard/PluginTheme;

.field private mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter;->Companion:Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Landroidx/recyclerview/widget/k1;-><init>()V

    .line 2
    new-instance p1, Lcom/honeyspace/search/plugin/honeyboard/PluginCommonTheme;

    invoke-direct {p1}, Lcom/honeyspace/search/plugin/honeyboard/PluginCommonTheme;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter;->mPluginTheme:Lcom/honeyspace/search/plugin/honeyboard/PluginTheme;

    .line 3
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter;->mList:Ljava/util/List;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/search/plugin/honeyboard/PluginTheme;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "pluginTheme"

    invoke-static {p2, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    invoke-direct {p0}, Landroidx/recyclerview/widget/k1;-><init>()V

    .line 5
    new-instance p1, Lcom/honeyspace/search/plugin/honeyboard/PluginCommonTheme;

    invoke-direct {p1}, Lcom/honeyspace/search/plugin/honeyboard/PluginCommonTheme;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter;->mPluginTheme:Lcom/honeyspace/search/plugin/honeyboard/PluginTheme;

    .line 6
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter;->mList:Ljava/util/List;

    .line 7
    iput-object p2, p0, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter;->mPluginTheme:Lcom/honeyspace/search/plugin/honeyboard/PluginTheme;

    return-void
.end method

.method public static synthetic a(Landroidx/recyclerview/widget/RecyclerView;I)V
    .locals 0

    invoke-static {p0, p1}, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter;->collapseView$lambda$2$lambda$1(Landroidx/recyclerview/widget/RecyclerView;I)V

    return-void
.end method

.method private static final collapseView$lambda$2$lambda$1(Landroidx/recyclerview/widget/RecyclerView;I)V
    .locals 1

    const-string v0, "$it"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V

    return-void
.end method

.method public static synthetic loadImage$default(Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter;Landroid/widget/ImageView;Lcom/honeyspace/search/plugin/honeyboard/imageloader/LoaderIcon;ZILjava/lang/Object;)V
    .locals 0

    if-nez p5, :cond_1

    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_0

    const/4 p3, 0x1

    :cond_0
    invoke-virtual {p0, p1, p2, p3}, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter;->loadImage(Landroid/widget/ImageView;Lcom/honeyspace/search/plugin/honeyboard/imageloader/LoaderIcon;Z)V

    return-void

    :cond_1
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "Super calls with default arguments not supported in this target, function: loadImage"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public final collapseView(I)V
    .locals 3

    iget-boolean v0, p0, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter;->mIsExpandedView:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter;->mPluginCallback:Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;->switchToDefaultViewSize()V

    :cond_1
    iget-object p0, p0, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz p0, :cond_2

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lq0/n;

    const/4 v2, 0x2

    invoke-direct {v1, p1, v2, p0}, Lq0/n;-><init>(IILjava/lang/Object;)V

    const-wide/16 p0, 0xc8

    invoke-virtual {v0, v1, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_2
    return-void
.end method

.method public getItemCount()I
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter;->mList:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0
.end method

.method public getItemViewType(I)I
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter;->mList:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/search/plugin/honeyboard/BeeContent;

    instance-of p1, p0, Lcom/honeyspace/search/plugin/honeyboard/ContactsBeeContent;

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    instance-of p1, p0, Lcom/honeyspace/search/plugin/honeyboard/GalleryBeeContent;

    if-eqz p1, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    instance-of p1, p0, Lcom/honeyspace/search/plugin/honeyboard/MelonBeeContent;

    if-eqz p1, :cond_2

    const/4 v0, 0x4

    goto :goto_0

    :cond_2
    instance-of p0, p0, Lcom/honeyspace/search/plugin/honeyboard/NetflixBeeContent;

    if-eqz p0, :cond_3

    const/4 v0, 0x5

    :cond_3
    :goto_0
    return v0
.end method

.method public final loadImage(Landroid/widget/ImageView;Lcom/honeyspace/search/plugin/honeyboard/imageloader/LoaderIcon;Z)V
    .locals 6

    if-eqz p1, :cond_0

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getDefault()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p0

    invoke-static {p0}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter$loadImage$1$1;

    const/4 p0, 0x0

    invoke-direct {v3, p2, p1, p0}, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter$loadImage$1$1;-><init>(Lcom/honeyspace/search/plugin/honeyboard/imageloader/LoaderIcon;Landroid/widget/ImageView;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_0
    return-void
.end method

.method public onAttachedToRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 1

    const-string v0, "recyclerView"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    return-void
.end method

.method public onBindViewHolder(Landroidx/recyclerview/widget/t2;I)V
    .locals 7

    const-string v0, "viewHolder"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter;->mList:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Lcom/honeyspace/search/plugin/honeyboard/BeeContent;

    iget-object v5, p0, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter;->mPluginTheme:Lcom/honeyspace/search/plugin/honeyboard/PluginTheme;

    invoke-static {v5}, Lgi/k;->j(Ljava/lang/Object;)V

    iget-object v6, p0, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter;->mPluginCallback:Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    invoke-interface/range {v1 .. v6}, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardInterface;->onBindViewHolder(Landroidx/recyclerview/widget/t2;ILcom/honeyspace/search/plugin/honeyboard/BeeContent;Lcom/honeyspace/search/plugin/honeyboard/PluginTheme;Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;)V

    return-void
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/t2;
    .locals 0

    const-string p2, "viewGroup"

    invoke-static {p1, p2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p0, p1}, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardInterface;->getCreatedViewHolder(Landroid/view/ViewGroup;)Landroidx/recyclerview/widget/t2;

    move-result-object p0

    return-object p0
.end method

.method public final setExpandedStatus(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter;->mIsExpandedView:Z

    return-void
.end method

.method public final setItems(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Lcom/honeyspace/search/plugin/honeyboard/BeeContent;",
            ">;)V"
        }
    .end annotation

    const-string v0, "items"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter;->mList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    iget-object v0, p0, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter;->mList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {p0}, Landroidx/recyclerview/widget/k1;->notifyDataSetChanged()V

    return-void
.end method

.method public final setPluginCallback(Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter;->mPluginCallback:Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;

    return-void
.end method
