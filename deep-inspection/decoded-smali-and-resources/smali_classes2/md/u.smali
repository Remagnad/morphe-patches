.class public final Lmd/u;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Lmd/v;

.field public h:Ljava/util/List;

.field public i:Landroid/os/UserHandle;

.field public j:Ljava/util/Iterator;

.field public k:Lod/a;

.field public l:Ljava/lang/String;

.field public m:I

.field public synthetic n:Ljava/lang/Object;

.field public final synthetic o:Lmd/v;

.field public p:I


# direct methods
.method public constructor <init>(Lmd/v;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lmd/u;->o:Lmd/v;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    iput-object p1, p0, Lmd/u;->n:Ljava/lang/Object;

    iget p1, p0, Lmd/u;->p:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lmd/u;->p:I

    const/4 p1, 0x0

    iget-object v0, p0, Lmd/u;->o:Lmd/v;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1, p0}, Lmd/v;->c(Ljava/util/concurrent/CopyOnWriteArrayList;ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
