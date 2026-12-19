.class public final Lue/x0;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/f;


# instance fields
.field public synthetic e:Lcom/android/systemui/shared/recents/model/ThumbnailData;

.field public synthetic h:Z

.field public final synthetic i:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lue/x0;->i:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;

    const/4 p1, 0x3

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lcom/android/systemui/shared/recents/model/ThumbnailData;

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    check-cast p3, Lkotlin/coroutines/Continuation;

    new-instance v0, Lue/x0;

    iget-object p0, p0, Lue/x0;->i:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;

    invoke-direct {v0, p0, p3}, Lue/x0;-><init>(Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lue/x0;->e:Lcom/android/systemui/shared/recents/model/ThumbnailData;

    iput-boolean p2, v0, Lue/x0;->h:Z

    sget-object p0, Lmm/n;->a:Lmm/n;

    invoke-virtual {v0, p0}, Lue/x0;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lue/x0;->e:Lcom/android/systemui/shared/recents/model/ThumbnailData;

    iget-boolean v0, p0, Lue/x0;->h:Z

    if-eqz v0, :cond_0

    iget-object p0, p0, Lue/x0;->i:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;->t:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/taskScene/domain/repository/AppLockRepository;

    invoke-interface {p0}, Lcom/honeyspace/ui/common/taskScene/domain/repository/AppLockRepository;->getAppLockBitmap()Landroid/graphics/Bitmap;

    move-result-object p0

    goto :goto_0

    :cond_0
    iget-object p0, p1, Lcom/android/systemui/shared/recents/model/ThumbnailData;->thumbnail:Landroid/graphics/Bitmap;

    :goto_0
    invoke-static {p1, p0, v0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->getTaskSceneData(Lcom/android/systemui/shared/recents/model/ThumbnailData;Landroid/graphics/Bitmap;Z)Lcom/honeyspace/ui/common/taskScene/TaskSceneData;

    move-result-object p0

    return-object p0
.end method
