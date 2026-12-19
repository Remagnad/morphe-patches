.class public final Lf9/h1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public synthetic e:Ljava/lang/Object;

.field public h:I

.field public final synthetic i:Lf9/i1;


# direct methods
.method public constructor <init>(Lf9/i1;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lf9/h1;->i:Lf9/i1;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lf9/h1;->e:Ljava/lang/Object;

    iget p1, p0, Lf9/h1;->h:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lf9/h1;->h:I

    iget-object p1, p0, Lf9/h1;->i:Lf9/i1;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Lf9/i1;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
