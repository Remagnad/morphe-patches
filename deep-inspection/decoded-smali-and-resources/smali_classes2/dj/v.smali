.class public final Ldj/v;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Ldj/y;

.field public h:Ljava/util/List;

.field public i:Ljava/util/List;

.field public j:Ljava/util/Iterator;

.field public synthetic k:Ljava/lang/Object;

.field public final synthetic l:Ldj/y;

.field public m:I


# direct methods
.method public constructor <init>(Ldj/y;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Ldj/v;->l:Ldj/y;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Ldj/v;->k:Ljava/lang/Object;

    iget p1, p0, Ldj/v;->m:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Ldj/v;->m:I

    iget-object p1, p0, Ldj/v;->l:Ldj/y;

    invoke-virtual {p1, p0}, Ldj/y;->k(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
