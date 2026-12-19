.class public final Lg1/o;
.super Lg1/p;
.source "SourceFile"


# instance fields
.field public final a:Lum/e;

.field public final b:Lkotlinx/coroutines/CompletableDeferred;

.field public final c:Lg1/l0;

.field public final d:Lkotlin/coroutines/CoroutineContext;


# direct methods
.method public constructor <init>(Lum/e;Lkotlinx/coroutines/CompletableDeferred;Lg1/l0;Lkotlin/coroutines/CoroutineContext;)V
    .locals 1

    const-string v0, "ack"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "callerContext"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Lg1/p;-><init>()V

    iput-object p1, p0, Lg1/o;->a:Lum/e;

    iput-object p2, p0, Lg1/o;->b:Lkotlinx/coroutines/CompletableDeferred;

    iput-object p3, p0, Lg1/o;->c:Lg1/l0;

    iput-object p4, p0, Lg1/o;->d:Lkotlin/coroutines/CoroutineContext;

    return-void
.end method
