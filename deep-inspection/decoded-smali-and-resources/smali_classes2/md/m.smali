.class public final Lmd/m;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Lmd/n;

.field public h:Ljava/util/Set;

.field public i:Ljava/util/Set;

.field public j:Ljava/util/Set;

.field public k:Ljava/util/Iterator;

.field public l:Ljava/util/Set;

.field public synthetic m:Ljava/lang/Object;

.field public final synthetic n:Lmd/n;

.field public o:I


# direct methods
.method public constructor <init>(Lmd/n;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lmd/m;->n:Lmd/n;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lmd/m;->m:Ljava/lang/Object;

    iget p1, p0, Lmd/m;->o:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lmd/m;->o:I

    iget-object p1, p0, Lmd/m;->n:Lmd/n;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, v0, v0, p0}, Lmd/n;->a(Ljava/util/Set;Ljava/util/Set;Ljava/util/Set;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
