.class public final Lg9/e3;
.super Lg9/f0;
.source "SourceFile"


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    const-string v0, "SEARCH_MORE"

    invoke-direct {p0, v0, p1}, Lg9/f0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final g(Lg9/v;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 2

    new-instance p1, Lc9/w0;

    iget-object p2, p0, Lg9/f0;->h:Ljava/lang/String;

    const-string v0, "SEARCH_MORE"

    invoke-direct {p1, v0, p2}, Lc9/w0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p2, p1, Lc9/w0;->e:Ljava/util/ArrayList;

    new-instance v0, Lc9/d;

    invoke-direct {v0}, Lc9/d;-><init>()V

    iget-object p0, p0, Lg9/f0;->h:Ljava/lang/String;

    const-string v1, "<set-?>"

    invoke-static {p0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p0, v0, Lc9/i0;->b:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static {p1}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method
