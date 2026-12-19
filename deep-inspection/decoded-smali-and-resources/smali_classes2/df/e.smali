.class public final Ldf/e;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public synthetic e:Ljava/lang/Object;

.field public final synthetic h:Ldf/f;

.field public i:I


# direct methods
.method public constructor <init>(Ldf/f;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Ldf/e;->h:Ldf/f;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Ldf/e;->e:Ljava/lang/Object;

    iget p1, p0, Ldf/e;->i:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Ldf/e;->i:I

    iget-object p1, p0, Ldf/e;->h:Ldf/f;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Ldf/f;->l(Lcom/honeyspace/sdk/source/entity/ComponentKey;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
