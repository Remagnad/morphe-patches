.class public final Lja/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/sec/android/app/launcher/plugins/monetize/Monetize$Callback;


# instance fields
.field public final synthetic a:Lja/d;


# direct methods
.method public constructor <init>(Lja/d;)V
    .locals 0

    iput-object p1, p0, Lja/a;->a:Lja/d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final setEnabled(Z)V
    .locals 0

    return-void
.end method

.method public final showBadge(Z)V
    .locals 6

    iget-object p0, p0, Lja/a;->a:Lja/d;

    iget-object v0, p0, Lja/d;->h:Lkotlinx/coroutines/CoroutineScope;

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lja/b;

    const/4 v4, 0x0

    invoke-direct {v3, p0, p1, v4}, Lja/b;-><init>(Lja/d;ZLkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method
