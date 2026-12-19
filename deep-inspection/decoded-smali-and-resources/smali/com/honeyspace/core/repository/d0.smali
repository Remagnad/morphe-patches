.class public final Lcom/honeyspace/core/repository/d0;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public synthetic e:Ljava/lang/Object;

.field public h:I

.field public final synthetic i:Lcom/honeyspace/core/repository/e0;


# direct methods
.method public constructor <init>(Lcom/honeyspace/core/repository/e0;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/core/repository/d0;->i:Lcom/honeyspace/core/repository/e0;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lcom/honeyspace/core/repository/d0;->e:Ljava/lang/Object;

    iget p1, p0, Lcom/honeyspace/core/repository/d0;->h:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/honeyspace/core/repository/d0;->h:I

    iget-object p1, p0, Lcom/honeyspace/core/repository/d0;->i:Lcom/honeyspace/core/repository/e0;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Lcom/honeyspace/core/repository/e0;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
