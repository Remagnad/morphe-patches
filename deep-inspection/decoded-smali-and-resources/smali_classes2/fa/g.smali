.class public final Lfa/g;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Lfa/q;

.field public synthetic h:Ljava/lang/Object;

.field public final synthetic i:Lfa/q;

.field public j:I


# direct methods
.method public constructor <init>(Lfa/q;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lfa/g;->i:Lfa/q;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lfa/g;->h:Ljava/lang/Object;

    iget p1, p0, Lfa/g;->j:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lfa/g;->j:I

    iget-object p1, p0, Lfa/g;->i:Lfa/q;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Lfa/q;->l(Lcom/honeyspace/sdk/source/entity/ComponentKey;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
