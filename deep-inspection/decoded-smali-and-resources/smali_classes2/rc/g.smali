.class public final Lrc/g;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Lrc/h;

.field public h:Lkotlin/jvm/internal/z;

.field public i:Lkotlin/jvm/internal/z;

.field public j:Landroid/content/Intent;

.field public synthetic k:Ljava/lang/Object;

.field public final synthetic l:Lrc/h;

.field public m:I


# direct methods
.method public constructor <init>(Lrc/h;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lrc/g;->l:Lrc/h;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lrc/g;->k:Ljava/lang/Object;

    iget p1, p0, Lrc/g;->m:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lrc/g;->m:I

    iget-object p1, p0, Lrc/g;->l:Lrc/h;

    const/4 v0, 0x0

    invoke-static {p1, v0, p0}, Lrc/h;->a(Lrc/h;Landroid/os/Bundle;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
