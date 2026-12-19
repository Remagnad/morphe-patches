.class public final Ldj/u;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Ldj/y;

.field public h:Lui/i;

.field public i:Lkotlin/jvm/internal/z;

.field public j:Ljava/util/Iterator;

.field public synthetic k:Ljava/lang/Object;

.field public final synthetic l:Ldj/y;

.field public m:I


# direct methods
.method public constructor <init>(Ldj/y;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Ldj/u;->l:Ldj/y;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Ldj/u;->k:Ljava/lang/Object;

    iget p1, p0, Ldj/u;->m:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Ldj/u;->m:I

    iget-object p1, p0, Ldj/u;->l:Ldj/y;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, v0, v0, p0}, Ldj/y;->j(Lui/i;Ljava/util/List;Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
