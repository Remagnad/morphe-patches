.class public final Laj/b;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Laj/c;

.field public h:Laj/n;

.field public i:Ljava/util/Collection;

.field public j:Ljava/util/Iterator;

.field public synthetic k:Ljava/lang/Object;

.field public final synthetic l:Laj/c;

.field public m:I


# direct methods
.method public constructor <init>(Laj/c;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Laj/b;->l:Laj/c;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Laj/b;->k:Ljava/lang/Object;

    iget p1, p0, Laj/b;->m:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Laj/b;->m:I

    iget-object p1, p0, Laj/b;->l:Laj/c;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Laj/c;->a(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
