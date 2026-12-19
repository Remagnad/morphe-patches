.class public final Lpf/g;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public synthetic e:Ljava/lang/Object;

.field public h:I

.field public final synthetic i:Lk2/d;


# direct methods
.method public constructor <init>(Lk2/d;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lpf/g;->i:Lk2/d;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lpf/g;->e:Ljava/lang/Object;

    iget p1, p0, Lpf/g;->h:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lpf/g;->h:I

    iget-object p1, p0, Lpf/g;->i:Lk2/d;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Lk2/d;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
