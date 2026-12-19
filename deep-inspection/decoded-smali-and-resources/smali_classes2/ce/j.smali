.class public final Lce/j;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lfe/c;
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Landroid/content/Context;

.field public final h:Lkotlinx/coroutines/CoroutineDispatcher;

.field public final i:Lcom/honeyspace/sdk/HoneySystemSource;

.field public final j:Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

.field public final k:Ljava/lang/String;

.field public final l:Lmm/j;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/sdk/HoneySystemSource;Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "dispatcher"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySystemSource"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "styler"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lce/j;->e:Landroid/content/Context;

    iput-object p2, p0, Lce/j;->h:Lkotlinx/coroutines/CoroutineDispatcher;

    iput-object p3, p0, Lce/j;->i:Lcom/honeyspace/sdk/HoneySystemSource;

    iput-object p4, p0, Lce/j;->j:Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    const-string p1, "TaskDataRepositoryImpl"

    iput-object p1, p0, Lce/j;->k:Ljava/lang/String;

    new-instance p1, Lce/c;

    invoke-direct {p1, p0}, Lce/c;-><init>(Lce/j;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lce/j;->l:Lmm/j;

    return-void
.end method

.method public static final a(Lce/j;Lcom/android/systemui/shared/recents/model/Task$TaskKey;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 6

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v0, p2, Lce/d;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lce/d;

    iget v1, v0, Lce/d;->j:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lce/d;->j:I

    goto :goto_0

    :cond_0
    new-instance v0, Lce/d;

    invoke-direct {v0, p0, p2}, Lce/d;-><init>(Lce/j;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p2, v0, Lce/d;->h:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lce/d;->j:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-object p0, v0, Lce/d;->e:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    new-instance p2, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {p1}, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->getComponent()Landroid/content/ComponentName;

    move-result-object v2

    const-string v4, "key.component"

    invoke-static {v2, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget v4, p1, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->userId:I

    invoke-direct {p2, v2, v4}, Lcom/honeyspace/sdk/source/entity/ComponentKey;-><init>(Landroid/content/ComponentName;I)V

    new-instance v2, Lce/e;

    const/4 v4, 0x0

    invoke-direct {v2, p0, p2, p1, v4}, Lce/e;-><init>(Lce/j;Lcom/honeyspace/sdk/source/entity/ComponentKey;Lcom/android/systemui/shared/recents/model/Task$TaskKey;Lkotlin/coroutines/Continuation;)V

    iput-object p2, v0, Lce/d;->e:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iput v3, v0, Lce/d;->j:I

    iget-object p0, p0, Lce/j;->h:Lkotlinx/coroutines/CoroutineDispatcher;

    invoke-static {p0, v2, v0}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v1, :cond_3

    goto :goto_2

    :cond_3
    move-object v5, p2

    move-object p2, p0

    move-object p0, v5

    :goto_1
    check-cast p2, Lmm/f;

    new-instance v1, Lee/a;

    iget-object p1, p2, Lmm/f;->e:Ljava/lang/Object;

    check-cast p1, Landroid/graphics/drawable/Drawable;

    iget-object p2, p2, Lmm/f;->h:Ljava/lang/Object;

    check-cast p2, Ljava/lang/CharSequence;

    invoke-direct {v1, p0, p1, p2}, Lee/a;-><init>(Lcom/honeyspace/sdk/source/entity/ComponentKey;Landroid/graphics/drawable/Drawable;Ljava/lang/CharSequence;)V

    :goto_2
    return-object v1
.end method

.method public static final b(Lce/j;Lcom/android/systemui/shared/recents/model/Task;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 4

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v0, p3, Lce/f;

    if-eqz v0, :cond_0

    move-object v0, p3

    check-cast v0, Lce/f;

    iget v1, v0, Lce/f;->k:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lce/f;->k:I

    goto :goto_0

    :cond_0
    new-instance v0, Lce/f;

    invoke-direct {v0, p0, p3}, Lce/f;-><init>(Lce/j;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p3, v0, Lce/f;->i:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lce/f;->k:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-object p1, v0, Lce/f;->h:Lcom/android/systemui/shared/recents/model/Task;

    iget-object p0, v0, Lce/f;->e:Lce/j;

    invoke-static {p3}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p3}, Luh/a;->l0(Ljava/lang/Object;)V

    new-instance p3, Lce/g;

    const/4 v2, 0x0

    invoke-direct {p3, p0, p1, p2, v2}, Lce/g;-><init>(Lce/j;Lcom/android/systemui/shared/recents/model/Task;ZLkotlin/coroutines/Continuation;)V

    iput-object p0, v0, Lce/f;->e:Lce/j;

    iput-object p1, v0, Lce/f;->h:Lcom/android/systemui/shared/recents/model/Task;

    iput v3, v0, Lce/f;->k:I

    iget-object p2, p0, Lce/j;->h:Lkotlinx/coroutines/CoroutineDispatcher;

    invoke-static {p2, p3, v0}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p3

    if-ne p3, v1, :cond_3

    goto :goto_2

    :cond_3
    :goto_1
    move-object v1, p3

    check-cast v1, Lcom/android/systemui/shared/recents/model/ThumbnailData;

    iget-object p2, v1, Lcom/android/systemui/shared/recents/model/ThumbnailData;->thumbnail:Landroid/graphics/Bitmap;

    if-nez p2, :cond_4

    iget-object p1, p1, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    iget p1, p1, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->id:I

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "taskId = "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", thumbnail is null"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_4
    :goto_2
    return-object v1
.end method


# virtual methods
.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lce/j;->k:Ljava/lang/String;

    return-object p0
.end method
