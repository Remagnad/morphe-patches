.class public final Lf9/u;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Lf9/y;

.field public h:Lkotlinx/coroutines/sync/Mutex;

.field public synthetic i:Ljava/lang/Object;

.field public final synthetic j:Lf9/y;

.field public k:I


# direct methods
.method public constructor <init>(Lf9/y;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lf9/u;->j:Lf9/y;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lf9/u;->i:Ljava/lang/Object;

    iget p1, p0, Lf9/u;->k:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lf9/u;->k:I

    iget-object p1, p0, Lf9/u;->j:Lf9/y;

    invoke-virtual {p1, p0}, Lf9/y;->c(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
