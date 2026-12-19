.class public final Ldj/k;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Lcom/honeyspace/ui/common/util/GroupTask;

.field public h:Ljava/util/List;

.field public i:Lcom/honeyspace/sdk/source/entity/ComponentKey;

.field public synthetic j:Ljava/lang/Object;

.field public final synthetic k:Ldj/y;

.field public l:I


# direct methods
.method public constructor <init>(Ldj/y;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Ldj/k;->k:Ldj/y;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    iput-object p1, p0, Ldj/k;->j:Ljava/lang/Object;

    iget p1, p0, Ldj/k;->l:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Ldj/k;->l:I

    iget-object v0, p0, Ldj/k;->k:Ldj/y;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v7, p0

    invoke-virtual/range {v0 .. v7}, Ldj/y;->g(Lcom/honeyspace/ui/common/util/GroupTask;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
