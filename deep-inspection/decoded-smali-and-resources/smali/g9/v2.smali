.class public final Lg9/v2;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Lc9/w0;

.field public h:Lc9/w0;

.field public i:Ljava/util/ArrayList;

.field public synthetic j:Ljava/lang/Object;

.field public final synthetic k:Lg9/x2;

.field public l:I


# direct methods
.method public constructor <init>(Lg9/x2;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lg9/v2;->k:Lg9/x2;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lg9/v2;->j:Ljava/lang/Object;

    iget p1, p0, Lg9/v2;->l:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lg9/v2;->l:I

    iget-object p1, p0, Lg9/v2;->k:Lg9/x2;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Lg9/x2;->g(Lg9/v;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
