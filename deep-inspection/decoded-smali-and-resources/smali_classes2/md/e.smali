.class public final Lmd/e;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Lmd/k;

.field public h:Ljava/util/ArrayList;

.field public synthetic i:Ljava/lang/Object;

.field public final synthetic j:Lmd/k;

.field public k:I


# direct methods
.method public constructor <init>(Lmd/k;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lmd/e;->j:Lmd/k;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lmd/e;->i:Ljava/lang/Object;

    iget p1, p0, Lmd/e;->k:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lmd/e;->k:I

    iget-object p1, p0, Lmd/e;->j:Lmd/k;

    invoke-static {p1, p0}, Lmd/k;->e(Lmd/k;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
