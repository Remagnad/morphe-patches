.class public final Lg9/h3;
.super Lg9/f0;
.source "SourceFile"


# instance fields
.field public final k:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    const-string v0, "WEB_SEARCH"

    invoke-direct {p0, v0, p1}, Lg9/f0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "https://m.so.com/s?q=%s&srcg=cs_sxllq_5&nav=1&src=home"

    iput-object p1, p0, Lg9/h3;->k:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final g(Lg9/v;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 5

    sget-boolean p2, Le9/c;->d:Z

    const-string v0, "WEB_SEARCH"

    if-eqz p2, :cond_0

    invoke-virtual {p1}, Lg9/v;->d()Z

    move-result p1

    if-eqz p1, :cond_0

    new-instance p1, Lc9/w0;

    iget-object p2, p0, Lg9/f0;->h:Ljava/lang/String;

    invoke-direct {p1, v0, p2}, Lc9/w0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p2, p1, Lc9/w0;->e:Ljava/util/ArrayList;

    new-instance v0, Lc9/f0;

    invoke-direct {v0}, Lc9/f0;-><init>()V

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    iget-object v3, p0, Lg9/f0;->h:Ljava/lang/String;

    invoke-static {v3}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-static {v2, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v1

    iget-object p0, p0, Lg9/h3;->k:Ljava/lang/String;

    invoke-static {p0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "format(this, *args)"

    invoke-static {p0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p0, v0, Lc9/f0;->m:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static {p1}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0

    :cond_0
    new-instance p1, Lc9/v0;

    iget-object p0, p0, Lg9/f0;->h:Ljava/lang/String;

    invoke-direct {p1, v0, p0}, Lc9/v0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p1}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method
