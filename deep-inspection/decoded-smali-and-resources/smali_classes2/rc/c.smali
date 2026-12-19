.class public final Lrc/c;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Lkotlinx/coroutines/flow/MutableSharedFlow;

.field public synthetic h:Ljava/lang/Object;

.field public final synthetic i:Lrc/a;

.field public j:I


# direct methods
.method public constructor <init>(Lrc/a;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lrc/c;->i:Lrc/a;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lrc/c;->h:Ljava/lang/Object;

    iget p1, p0, Lrc/c;->j:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lrc/c;->j:I

    iget-object p1, p0, Lrc/c;->i:Lrc/a;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Lrc/a;->a(Landroid/os/Bundle;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
