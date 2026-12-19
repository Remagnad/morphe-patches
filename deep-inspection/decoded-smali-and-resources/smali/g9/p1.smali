.class public final Lg9/p1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Lg9/u1;

.field public h:Ljava/lang/Object;

.field public i:Lc9/w0;

.field public synthetic j:Ljava/lang/Object;

.field public final synthetic k:Lg9/u1;

.field public l:I


# direct methods
.method public constructor <init>(Lg9/u1;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lg9/p1;->k:Lg9/u1;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lg9/p1;->j:Ljava/lang/Object;

    iget p1, p0, Lg9/p1;->l:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lg9/p1;->l:I

    iget-object p1, p0, Lg9/p1;->k:Lg9/u1;

    const/4 v0, 0x0

    invoke-static {p1, v0, v0, p0}, Lg9/u1;->j(Lg9/u1;Lg9/v;Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
