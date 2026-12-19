.class public final Lnl/f;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Lnl/g;

.field public h:Z

.field public synthetic i:Ljava/lang/Object;

.field public final synthetic j:Lnl/g;

.field public k:I


# direct methods
.method public constructor <init>(Lnl/g;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lnl/f;->j:Lnl/g;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lnl/f;->i:Ljava/lang/Object;

    iget p1, p0, Lnl/f;->k:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lnl/f;->k:I

    iget-object p1, p0, Lnl/f;->j:Lnl/g;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Lnl/g;->a(ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
