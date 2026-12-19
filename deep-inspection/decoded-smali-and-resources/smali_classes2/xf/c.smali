.class public final Lxf/c;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Lxf/d;

.field public h:Landroid/content/SharedPreferences;

.field public i:Landroid/content/SharedPreferences$Editor;

.field public j:Ljava/util/Iterator;

.field public k:Ljava/lang/String;

.field public synthetic l:Ljava/lang/Object;

.field public final synthetic m:Lxf/d;

.field public n:I


# direct methods
.method public constructor <init>(Lxf/d;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lxf/c;->m:Lxf/d;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lxf/c;->l:Ljava/lang/Object;

    iget p1, p0, Lxf/c;->n:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lxf/c;->n:I

    iget-object p1, p0, Lxf/c;->m:Lxf/d;

    invoke-virtual {p1, p0}, Lxf/d;->migrate(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
