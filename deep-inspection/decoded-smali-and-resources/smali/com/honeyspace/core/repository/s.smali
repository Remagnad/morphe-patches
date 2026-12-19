.class public final Lcom/honeyspace/core/repository/s;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Lcom/honeyspace/core/repository/t;

.field public h:Ljava/util/List;

.field public synthetic i:Ljava/lang/Object;

.field public final synthetic j:Lcom/honeyspace/core/repository/t;

.field public k:I


# direct methods
.method public constructor <init>(Lcom/honeyspace/core/repository/t;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/core/repository/s;->j:Lcom/honeyspace/core/repository/t;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lcom/honeyspace/core/repository/s;->i:Ljava/lang/Object;

    iget p1, p0, Lcom/honeyspace/core/repository/s;->k:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/honeyspace/core/repository/s;->k:I

    iget-object p1, p0, Lcom/honeyspace/core/repository/s;->j:Lcom/honeyspace/core/repository/t;

    invoke-virtual {p1, p0}, Lcom/honeyspace/core/repository/t;->e(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
