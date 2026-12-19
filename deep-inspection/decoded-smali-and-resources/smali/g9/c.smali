.class public final Lg9/c;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Lf9/p1;

.field public final b:Lf9/l0;

.field public final c:Lf9/b2;

.field public final d:Lcom/honeyspace/sdk/source/ShortcutDataSource;

.field public final e:Ljava/lang/String;

.field public final f:Ljava/lang/String;

.field public final g:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lf9/p1;Lf9/l0;Lf9/b2;Lcom/honeyspace/sdk/source/ShortcutDataSource;)V
    .locals 1
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "searchableManager"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "netflixManager"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "spotifyRecommendManager"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "shortcutDataSource"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lg9/c;->a:Lf9/p1;

    iput-object p2, p0, Lg9/c;->b:Lf9/l0;

    iput-object p3, p0, Lg9/c;->c:Lf9/b2;

    iput-object p4, p0, Lg9/c;->d:Lcom/honeyspace/sdk/source/ShortcutDataSource;

    const-string p1, "com.iloen.melon"

    iput-object p1, p0, Lg9/c;->e:Ljava/lang/String;

    const-string p1, "com.spotify.music"

    iput-object p1, p0, Lg9/c;->f:Ljava/lang/String;

    const-string p1, "com.netflix.mediaclient"

    iput-object p1, p0, Lg9/c;->g:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;Ljava/lang/String;)Lg9/f0;
    .locals 3

    const-string v0, "packageName"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "keyword"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lg9/c;->g:Ljava/lang/String;

    invoke-static {p1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    iget-object v1, p0, Lg9/c;->a:Lf9/p1;

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    const-string p1, "com.netflix.mediaclient"

    invoke-virtual {v1, p1}, Lf9/p1;->isEnabled(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    new-instance v2, Lg9/l;

    iget-object p0, p0, Lg9/c;->b:Lf9/l0;

    invoke-direct {v2, p2, p0}, Lg9/l;-><init>(Ljava/lang/String;Lf9/l0;)V

    :cond_0
    return-object v2

    :cond_1
    iget-object v0, p0, Lg9/c;->f:Ljava/lang/String;

    invoke-static {p1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string p1, "com.spotify.music/"

    invoke-virtual {v1, p1}, Lf9/p1;->isEnabled(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    new-instance v2, Lg9/t;

    iget-object p0, p0, Lg9/c;->c:Lf9/b2;

    invoke-direct {v2, p2, p0}, Lg9/t;-><init>(Ljava/lang/String;Lf9/b2;)V

    :cond_2
    return-object v2

    :cond_3
    iget-object p0, p0, Lg9/c;->e:Ljava/lang/String;

    invoke-static {p1, p0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_4

    const-string p0, "com.iloen.melon/"

    invoke-virtual {v1, p0}, Lf9/p1;->isEnabled(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_4

    new-instance v2, Lg9/g;

    invoke-direct {v2, p2}, Lg9/g;-><init>(Ljava/lang/String;)V

    :cond_4
    return-object v2
.end method
