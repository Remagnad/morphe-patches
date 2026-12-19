.class public final Lmd/f;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Ljava/util/ArrayList;

.field public synthetic h:Ljava/lang/Object;

.field public final synthetic i:Lmd/k;

.field public j:I


# direct methods
.method public constructor <init>(Lmd/k;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lmd/f;->i:Lmd/k;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lmd/f;->h:Ljava/lang/Object;

    iget p1, p0, Lmd/f;->j:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lmd/f;->j:I

    iget-object p1, p0, Lmd/f;->i:Lmd/k;

    invoke-virtual {p1, p0}, Lmd/k;->d(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
