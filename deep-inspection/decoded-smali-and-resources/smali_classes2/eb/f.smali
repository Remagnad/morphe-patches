.class public final Leb/f;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public final synthetic e:Leb/o0;

.field public final synthetic h:Lcb/n;

.field public final synthetic i:Z


# direct methods
.method public constructor <init>(Leb/o0;Lcb/n;ZLkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Leb/f;->e:Leb/o0;

    iput-object p2, p0, Leb/f;->h:Lcb/n;

    iput-boolean p3, p0, Leb/f;->i:Z

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    new-instance p1, Leb/f;

    iget-object v0, p0, Leb/f;->h:Lcb/n;

    iget-boolean v1, p0, Leb/f;->i:Z

    iget-object p0, p0, Leb/f;->e:Leb/o0;

    invoke-direct {p1, p0, v0, v1, p2}, Leb/f;-><init>(Leb/o0;Lcb/n;ZLkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Leb/f;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Leb/f;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Leb/f;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Leb/f;->e:Leb/o0;

    iget-object v0, p1, Leb/o0;->o:Leb/d4;

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Leb/o0;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {p1}, Leb/o0;->n()Lhb/i0;

    move-result-object v2

    invoke-virtual {v2}, Lhb/i0;->S()Lcom/honeyspace/ui/common/model/FolderStyle;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/model/FolderStyle;->getIconSize()I

    move-result v2

    iget-object v3, p0, Leb/f;->h:Lcb/n;

    invoke-virtual {v0, v1, v3, v2}, Leb/d4;->a(Landroid/content/Context;Lcb/n;I)V

    iget-boolean p0, p0, Leb/f;->i:Z

    invoke-virtual {p1, v3, p0}, Leb/o0;->i(Lcb/n;Z)Lcom/honeyspace/ui/common/iconview/FolderIconInfo;

    move-result-object p0

    return-object p0

    :cond_0
    const-string p0, "previewIconApplier"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method
