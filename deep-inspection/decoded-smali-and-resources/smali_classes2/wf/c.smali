.class public final Lwf/c;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Lwf/d;

.field public h:Landroid/content/SharedPreferences;

.field public i:Landroid/content/SharedPreferences$Editor;

.field public j:Ljava/util/Iterator;

.field public k:Ljava/lang/String;

.field public synthetic l:Ljava/lang/Object;

.field public final synthetic m:Lwf/d;

.field public n:I


# direct methods
.method public constructor <init>(Lwf/d;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lwf/c;->m:Lwf/d;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lwf/c;->l:Ljava/lang/Object;

    iget p1, p0, Lwf/c;->n:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lwf/c;->n:I

    iget-object p1, p0, Lwf/c;->m:Lwf/d;

    invoke-virtual {p1, p0}, Lwf/d;->migrate(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
