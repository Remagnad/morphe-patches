.class public final Lj1/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lg1/h;


# instance fields
.field public final a:Lg1/h;


# direct methods
.method public constructor <init>(Lg1/k0;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lj1/c;->a:Lg1/h;

    return-void
.end method


# virtual methods
.method public final a(Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 2

    new-instance v0, Lj1/b;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lj1/b;-><init>(Lum/e;Lkotlin/coroutines/Continuation;)V

    iget-object p0, p0, Lj1/c;->a:Lg1/h;

    invoke-interface {p0, v0, p2}, Lg1/h;->a(Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final getData()Lkotlinx/coroutines/flow/Flow;
    .locals 0

    iget-object p0, p0, Lj1/c;->a:Lg1/h;

    invoke-interface {p0}, Lg1/h;->getData()Lkotlinx/coroutines/flow/Flow;

    move-result-object p0

    return-object p0
.end method
