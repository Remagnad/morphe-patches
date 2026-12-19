.class public final Lnl/j;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Lnl/m;

.field public h:Landroid/os/Bundle;

.field public synthetic i:Ljava/lang/Object;

.field public final synthetic j:Lnl/m;

.field public k:I


# direct methods
.method public constructor <init>(Lnl/m;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lnl/j;->j:Lnl/m;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lnl/j;->i:Ljava/lang/Object;

    iget p1, p0, Lnl/j;->k:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lnl/j;->k:I

    iget-object p1, p0, Lnl/j;->j:Lnl/m;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Lnl/m;->e(Landroid/os/Bundle;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
