.class public final Lp8/e0;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public synthetic e:Ljava/lang/Object;

.field public final synthetic h:Lp8/i0;


# direct methods
.method public constructor <init>(Lp8/i0;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lp8/e0;->h:Lp8/i0;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance v0, Lp8/e0;

    iget-object p0, p0, Lp8/e0;->h:Lp8/i0;

    invoke-direct {v0, p0, p2}, Lp8/e0;-><init>(Lp8/i0;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lp8/e0;->e:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Landroid/graphics/Point;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lp8/e0;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lp8/e0;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lp8/e0;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lp8/e0;->e:Ljava/lang/Object;

    check-cast p1, Landroid/graphics/Point;

    iget-object p0, p0, Lp8/e0;->h:Lp8/i0;

    iget-object p0, p0, Lp8/y;->i:Ljava/util/HashMap;

    const/4 v0, 0x0

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lp8/x;

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    iget-object p0, p0, Lp8/x;->b:Lcom/sec/android/app/launcher/plugins/Plugin;

    goto :goto_0

    :cond_0
    move-object p0, v0

    :goto_0
    instance-of v1, p0, Lcom/sec/android/app/launcher/plugins/folder/FolderFlexibleGrid;

    if-eqz v1, :cond_1

    move-object v0, p0

    check-cast v0, Lcom/sec/android/app/launcher/plugins/folder/FolderFlexibleGrid;

    :cond_1
    if-eqz v0, :cond_2

    iget p0, p1, Landroid/graphics/Point;->x:I

    iget p1, p1, Landroid/graphics/Point;->y:I

    invoke-interface {v0, p0, p1}, Lcom/sec/android/app/launcher/plugins/folder/FolderFlexibleGrid;->setCurrentFolderGrid(II)V

    :cond_2
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
