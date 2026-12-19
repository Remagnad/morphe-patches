.class public final Laf/f;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public final synthetic e:Laf/g;

.field public final synthetic h:Landroid/widget/ImageView;

.field public final synthetic i:Lye/a;


# direct methods
.method public constructor <init>(Laf/g;Landroid/widget/ImageView;Lye/a;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Laf/f;->e:Laf/g;

    iput-object p2, p0, Laf/f;->h:Landroid/widget/ImageView;

    iput-object p3, p0, Laf/f;->i:Lye/a;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    new-instance p1, Laf/f;

    iget-object v0, p0, Laf/f;->h:Landroid/widget/ImageView;

    iget-object v1, p0, Laf/f;->i:Lye/a;

    iget-object p0, p0, Laf/f;->e:Laf/g;

    invoke-direct {p1, p0, v0, v1, p2}, Laf/f;-><init>(Laf/g;Landroid/widget/ImageView;Lye/a;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Laf/f;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Laf/f;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Laf/f;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    const-string p1, "this@apply"

    iget-object v0, p0, Laf/f;->h:Landroid/widget/ImageView;

    invoke-static {v0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, Laf/f;->i:Lye/a;

    iget p1, p1, Lye/a;->a:I

    iget-object p0, p0, Laf/f;->e:Laf/g;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lcom/android/systemui/shared/system/ActivityManagerWrapper;->getInstance()Lcom/android/systemui/shared/system/ActivityManagerWrapper;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v1}, Lcom/android/systemui/shared/system/ActivityManagerWrapper;->getTaskThumbnail(IZ)Lcom/android/systemui/shared/recents/model/ThumbnailData;

    move-result-object p0

    iget-object p0, p0, Lcom/android/systemui/shared/recents/model/ThumbnailData;->thumbnail:Landroid/graphics/Bitmap;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
