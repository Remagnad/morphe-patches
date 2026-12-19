.class public final Lhc/h;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Lhc/k;

.field public h:I

.field public synthetic i:Ljava/lang/Object;

.field public final synthetic j:Lhc/k;

.field public k:I


# direct methods
.method public constructor <init>(Lhc/k;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lhc/h;->j:Lhc/k;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lhc/h;->i:Ljava/lang/Object;

    iget p1, p0, Lhc/h;->k:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lhc/h;->k:I

    iget-object p1, p0, Lhc/h;->j:Lhc/k;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Lhc/k;->moveItem(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
