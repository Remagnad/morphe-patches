.class public final Leb/c1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public synthetic e:I

.field public final synthetic h:Leb/h1;


# direct methods
.method public constructor <init>(Leb/h1;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Leb/c1;->h:Leb/h1;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance v0, Leb/c1;

    iget-object p0, p0, Leb/c1;->h:Leb/h1;

    invoke-direct {v0, p0, p2}, Leb/c1;-><init>(Leb/h1;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p0

    iput p0, v0, Leb/c1;->e:I

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Leb/c1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Leb/c1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Leb/c1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget p1, p0, Leb/c1;->e:I

    iget-object p0, p0, Leb/c1;->h:Leb/h1;

    invoke-virtual {p0}, Leb/h1;->F()Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;

    move-result-object v0

    iget v0, v0, Lhb/i0;->i:I

    if-ne v0, p1, :cond_0

    invoke-virtual {p0}, Leb/h1;->F()Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;

    move-result-object p1

    iget-boolean p1, p1, Lhb/i0;->k0:Z

    if-nez p1, :cond_0

    invoke-virtual {p0}, Leb/o0;->m()Lj8/m0;

    iget-object p1, p0, Leb/o0;->n:Lbb/g;

    new-instance v0, Leb/b1;

    const/4 v1, 0x2

    invoke-direct {v0, p0, v1}, Leb/b1;-><init>(Leb/h1;I)V

    const/4 v1, 0x0

    invoke-static {p1, v1, v0}, Lj8/m0;->h(Lbb/g;ZLum/c;)V

    invoke-virtual {p0}, Leb/h1;->F()Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;

    move-result-object p0

    const/4 p1, 0x1

    iput-boolean p1, p0, Lhb/i0;->k0:Z

    :cond_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
