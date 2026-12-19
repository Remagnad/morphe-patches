.class public final Leb/t2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public final synthetic e:Leb/w2;

.field public final synthetic h:Landroid/content/Context;

.field public final synthetic i:Lcom/honeyspace/common/utils/AccessibilityUtils;


# direct methods
.method public constructor <init>(Leb/w2;Landroid/content/Context;Lcom/honeyspace/common/utils/AccessibilityUtils;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Leb/t2;->e:Leb/w2;

    iput-object p2, p0, Leb/t2;->h:Landroid/content/Context;

    iput-object p3, p0, Leb/t2;->i:Lcom/honeyspace/common/utils/AccessibilityUtils;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    new-instance p1, Leb/t2;

    iget-object v0, p0, Leb/t2;->h:Landroid/content/Context;

    iget-object v1, p0, Leb/t2;->i:Lcom/honeyspace/common/utils/AccessibilityUtils;

    iget-object p0, p0, Leb/t2;->e:Leb/w2;

    invoke-direct {p1, p0, v0, v1, p2}, Leb/t2;-><init>(Leb/w2;Landroid/content/Context;Lcom/honeyspace/common/utils/AccessibilityUtils;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Landroid/content/Intent;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Leb/t2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Leb/t2;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Leb/t2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Leb/t2;->e:Leb/w2;

    invoke-virtual {p1}, Leb/w2;->i()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p1, Leb/w2;->j:Lhb/i0;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lhb/i0;->e0()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Leb/t2;->h:Landroid/content/Context;

    iget-object p0, p0, Leb/t2;->i:Lcom/honeyspace/common/utils/AccessibilityUtils;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, p0, v1}, Leb/w2;->e(Landroid/content/Context;Lcom/honeyspace/common/utils/AccessibilityUtils;Z)V

    goto :goto_0

    :cond_0
    const-string p0, "folderViewModel"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :cond_1
    :goto_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
