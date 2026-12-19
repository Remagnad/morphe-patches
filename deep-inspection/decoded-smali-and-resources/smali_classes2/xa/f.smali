.class public final Lxa/f;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public synthetic e:Ljava/lang/Object;

.field public final synthetic h:Lxa/l;


# direct methods
.method public constructor <init>(Lxa/l;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lxa/f;->h:Lxa/l;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance v0, Lxa/f;

    iget-object p0, p0, Lxa/f;->h:Lxa/l;

    invoke-direct {v0, p0, p2}, Lxa/f;-><init>(Lxa/l;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lxa/f;->e:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Ljava/lang/String;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lxa/f;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lxa/f;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lxa/f;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lxa/f;->e:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    iget-object p0, p0, Lxa/f;->h:Lxa/l;

    iget-object v0, p0, Lxa/l;->l:Lva/a;

    const/4 v1, 0x0

    const-string v2, "appsPickerContainerViewBinding"

    if-eqz v0, :cond_1

    iget-object v0, v0, Lva/a;->m:Landroidx/appcompat/widget/SearchView;

    const/4 v3, 0x1

    invoke-virtual {v0, p1, v3}, Landroidx/appcompat/widget/SearchView;->u(Ljava/lang/String;Z)V

    iget-object p0, p0, Lxa/l;->l:Lva/a;

    if-eqz p0, :cond_0

    iget-object p0, p0, Lva/a;->o:Lcom/honeyspace/ui/honeypots/appspicker/presentation/AppsPickerVoiceSearch;

    const/16 p1, 0x8

    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0

    :cond_0
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_1
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method
