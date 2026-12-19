.class public final Ll9/c;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Lo9/u;

.field public h:Ljava/util/List;

.field public i:Ljava/util/List;

.field public j:Ljava/util/ArrayList;

.field public synthetic k:Ljava/lang/Object;

.field public final synthetic l:Ll9/d;

.field public m:I


# direct methods
.method public constructor <init>(Ll9/d;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Ll9/c;->l:Ll9/d;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Ll9/c;->k:Ljava/lang/Object;

    iget p1, p0, Ll9/c;->m:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Ll9/c;->m:I

    iget-object p1, p0, Ll9/c;->l:Ll9/d;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Ll9/d;->g(Lo9/u;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
