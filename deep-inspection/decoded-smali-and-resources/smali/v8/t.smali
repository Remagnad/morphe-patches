.class public final Lv8/t;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Lv8/i0;

.field public synthetic h:Ljava/lang/Object;

.field public final synthetic i:Lv8/i0;

.field public j:I


# direct methods
.method public constructor <init>(Lv8/i0;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lv8/t;->i:Lv8/i0;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lv8/t;->h:Ljava/lang/Object;

    iget p1, p0, Lv8/t;->j:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lv8/t;->j:I

    iget-object p1, p0, Lv8/t;->i:Lv8/i0;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Lv8/i0;->p(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
