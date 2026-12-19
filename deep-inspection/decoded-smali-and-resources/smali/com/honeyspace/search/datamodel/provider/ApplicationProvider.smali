.class public final Lcom/honeyspace/search/datamodel/provider/ApplicationProvider;
.super Landroid/content/ContentProvider;
.source "SourceFile"


# instance fields
.field public final e:Ljava/lang/String;

.field public final h:Ljava/lang/String;

.field public final i:I

.field public final j:I

.field public final k:J

.field public final l:[Ljava/lang/String;

.field public final m:Landroid/content/UriMatcher;

.field public final n:Lmm/j;


# direct methods
.method public constructor <init>()V
    .locals 6

    invoke-direct {p0}, Landroid/content/ContentProvider;-><init>()V

    const-string v0, "ApplicationProvider"

    iput-object v0, p0, Lcom/honeyspace/search/datamodel/provider/ApplicationProvider;->e:Ljava/lang/String;

    const-string v0, "include_hidden_app"

    iput-object v0, p0, Lcom/honeyspace/search/datamodel/provider/ApplicationProvider;->h:Ljava/lang/String;

    const/4 v0, 0x1

    iput v0, p0, Lcom/honeyspace/search/datamodel/provider/ApplicationProvider;->i:I

    const/4 v1, 0x2

    iput v1, p0, Lcom/honeyspace/search/datamodel/provider/ApplicationProvider;->j:I

    const-wide/16 v2, 0x64

    iput-wide v2, p0, Lcom/honeyspace/search/datamodel/provider/ApplicationProvider;->k:J

    const-string v2, "packageName"

    const-string v3, "componentName"

    const-string v4, "user"

    const-string v5, "label"

    filled-new-array {v2, v3, v4, v5}, [Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/honeyspace/search/datamodel/provider/ApplicationProvider;->l:[Ljava/lang/String;

    new-instance v2, Landroid/content/UriMatcher;

    const/4 v3, -0x1

    invoke-direct {v2, v3}, Landroid/content/UriMatcher;-><init>(I)V

    const-string v3, "search/*"

    const-string v4, "com.samsung.android.app.galaxyfinder.applications"

    invoke-virtual {v2, v4, v3, v0}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    const-string v0, "search_finder/*"

    invoke-virtual {v2, v4, v0, v1}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    iput-object v2, p0, Lcom/honeyspace/search/datamodel/provider/ApplicationProvider;->m:Landroid/content/UriMatcher;

    new-instance v0, Lg1/y;

    const/16 v1, 0x1c

    invoke-direct {v0, v1, p0}, Lg1/y;-><init>(ILjava/lang/Object;)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/search/datamodel/provider/ApplicationProvider;->n:Lmm/j;

    return-void
.end method

.method public static final a(Lcom/honeyspace/search/datamodel/provider/ApplicationProvider;Ljava/lang/String;JZLandroid/os/CancellationSignal;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 7

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v0, p6, Lj9/b;

    if-eqz v0, :cond_0

    move-object v0, p6

    check-cast v0, Lj9/b;

    iget v1, v0, Lj9/b;->l:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lj9/b;->l:I

    goto :goto_0

    :cond_0
    new-instance v0, Lj9/b;

    invoke-direct {v0, p0, p6}, Lj9/b;-><init>(Lcom/honeyspace/search/datamodel/provider/ApplicationProvider;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p6, v0, Lj9/b;->j:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lj9/b;->l:I

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v5, :cond_1

    iget-wide p2, v0, Lj9/b;->i:J

    iget-object p1, v0, Lj9/b;->h:Ljava/lang/String;

    iget-object p0, v0, Lj9/b;->e:Lcom/honeyspace/search/datamodel/provider/ApplicationProvider;

    invoke-static {p6}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p6}, Luh/a;->l0(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroid/content/ContentProvider;->getContext()Landroid/content/Context;

    move-result-object p6

    if-eqz p6, :cond_6

    invoke-virtual {p6}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object v2

    invoke-virtual {v2, v3}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    move-result-object v2

    sget-object v6, Lf9/o;->a:Lmm/j;

    invoke-virtual {p0}, Landroid/content/ContentProvider;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-static {v6}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-static {v6}, Lf9/o;->d(Landroid/content/Context;)Z

    move-result v6

    if-eqz v6, :cond_3

    new-instance v0, Lf9/m;

    invoke-virtual {p6}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p6

    const-string v1, "it.contentResolver"

    invoke-static {p6, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "primaryLocale"

    invoke-static {v2, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v0, p6, v2, p5}, Lf9/m;-><init>(Landroid/content/ContentResolver;Ljava/util/Locale;Landroid/os/CancellationSignal;)V

    invoke-virtual {v0, p1, p2, p3, p4}, Lf9/m;->a(Ljava/lang/String;JZ)Ljava/util/List;

    move-result-object p4

    goto :goto_2

    :cond_3
    new-instance p4, Lf9/l;

    iget-object p5, p0, Lcom/honeyspace/search/datamodel/provider/ApplicationProvider;->n:Lmm/j;

    invoke-virtual {p5}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p5

    check-cast p5, Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-direct {p4, p5}, Lf9/l;-><init>(Lcom/honeyspace/sdk/HoneySystemSource;)V

    iput-object p0, v0, Lj9/b;->e:Lcom/honeyspace/search/datamodel/provider/ApplicationProvider;

    iput-object p1, v0, Lj9/b;->h:Ljava/lang/String;

    iput-wide p2, v0, Lj9/b;->i:J

    iput v5, v0, Lj9/b;->l:I

    invoke-virtual {p4, p1, p2, p3, v0}, Lf9/l;->a(Ljava/lang/String;JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p6

    if-ne p6, v1, :cond_4

    goto :goto_4

    :cond_4
    :goto_1
    move-object p4, p6

    check-cast p4, Ljava/util/List;

    :goto_2
    iget-object p5, p0, Lcom/honeyspace/search/datamodel/provider/ApplicationProvider;->e:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-eqz p4, :cond_5

    invoke-interface {p4}, Ljava/util/List;->size()I

    move-result p6

    invoke-static {p6}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v4

    :cond_5
    new-instance p6, Ljava/lang/StringBuilder;

    const-string v0, "queryApplication: k="

    invoke-direct {p6, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p6, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " l="

    invoke-virtual {p6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p6, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, " s="

    invoke-virtual {p6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p5, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v1, Landroid/database/MatrixCursor;

    iget-object p0, p0, Lcom/honeyspace/search/datamodel/provider/ApplicationProvider;->l:[Ljava/lang/String;

    invoke-direct {v1, p0}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    if-eqz p4, :cond_7

    invoke-interface {p4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_3
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_7

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lc9/b;

    const/4 p2, 0x4

    new-array p2, p2, [Ljava/lang/String;

    iget-object p3, p1, Lc9/b;->m:Ljava/lang/String;

    aput-object p3, p2, v3

    iget-object p3, p1, Lc9/b;->n:Ljava/lang/String;

    aput-object p3, p2, v5

    iget p3, p1, Lc9/b;->o:I

    invoke-static {p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p3

    const/4 p4, 0x2

    aput-object p3, p2, p4

    iget-object p1, p1, Lc9/i0;->a:Ljava/lang/String;

    const/4 p3, 0x3

    aput-object p1, p2, p3

    invoke-virtual {v1, p2}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    goto :goto_3

    :cond_6
    move-object v1, v4

    :cond_7
    :goto_4
    return-object v1
.end method


# virtual methods
.method public final delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 0

    const-string p0, "p0"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p0, -0x1

    return p0
.end method

.method public final getType(Landroid/net/Uri;)Ljava/lang/String;
    .locals 0

    const-string p0, "p0"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public final insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    .locals 0

    const-string p0, "p0"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public final onCreate()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public final query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 1

    const-string v0, "uri"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-virtual/range {p0 .. p5}, Lcom/honeyspace/search/datamodel/provider/ApplicationProvider;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0

    return-object p0
.end method

.method public final query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Landroid/os/CancellationSignal;)Landroid/database/Cursor;
    .locals 8

    const-string p2, "uri"

    invoke-static {p1, p2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_9

    const/4 p2, 0x0

    const/4 p3, 0x1

    if-eqz p4, :cond_2

    .line 3
    array-length p4, p4

    if-nez p4, :cond_0

    move p4, p3

    goto :goto_0

    :cond_0
    move p4, p2

    :goto_0
    if-eqz p4, :cond_1

    goto :goto_1

    :cond_1
    move p4, p2

    goto :goto_2

    :cond_2
    :goto_1
    move p4, p3

    :goto_2
    if-eqz p4, :cond_8

    .line 4
    invoke-static {p5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p4

    if-eqz p4, :cond_7

    const-string p4, "limit"

    .line 5
    invoke-virtual {p1, p4}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    if-eqz p4, :cond_3

    invoke-static {p4}, Ldn/l;->f0(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p4

    if-eqz p4, :cond_3

    invoke-virtual {p4}, Ljava/lang/Long;->longValue()J

    move-result-wide p4

    goto :goto_3

    :cond_3
    iget-wide p4, p0, Lcom/honeyspace/search/datamodel/provider/ApplicationProvider;->k:J

    :goto_3
    move-wide v3, p4

    .line 6
    invoke-virtual {p1}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object p4

    .line 7
    invoke-static {p4}, Landroid/net/Uri;->decode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 8
    iget-object p4, p0, Lcom/honeyspace/search/datamodel/provider/ApplicationProvider;->h:Ljava/lang/String;

    invoke-virtual {p1, p4, p2}, Landroid/net/Uri;->getBooleanQueryParameter(Ljava/lang/String;Z)Z

    move-result v5

    .line 9
    iget-object p4, p0, Lcom/honeyspace/search/datamodel/provider/ApplicationProvider;->m:Landroid/content/UriMatcher;

    invoke-virtual {p4, p1}, Landroid/content/UriMatcher;->match(Landroid/net/Uri;)I

    move-result p1

    .line 10
    iget p4, p0, Lcom/honeyspace/search/datamodel/provider/ApplicationProvider;->i:I

    if-ne p1, p4, :cond_4

    goto :goto_4

    .line 11
    :cond_4
    iget p4, p0, Lcom/honeyspace/search/datamodel/provider/ApplicationProvider;->j:I

    if-ne p1, p4, :cond_5

    :goto_4
    move p2, p3

    :cond_5
    const/4 p1, 0x0

    if-eqz p2, :cond_6

    .line 12
    new-instance p2, Lj9/a;

    const/4 v7, 0x0

    move-object v0, p2

    move-object v1, p0

    move-object v6, p6

    invoke-direct/range {v0 .. v7}, Lj9/a;-><init>(Lcom/honeyspace/search/datamodel/provider/ApplicationProvider;Ljava/lang/String;JZLandroid/os/CancellationSignal;Lkotlin/coroutines/Continuation;)V

    invoke-static {p1, p2, p3, p1}, Lkotlinx/coroutines/BuildersKt;->runBlocking$default(Lkotlin/coroutines/CoroutineContext;Lum/e;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    move-object p1, p0

    check-cast p1, Landroid/database/Cursor;

    :cond_6
    return-object p1

    :cond_7
    const-string p0, "sortOrder not allowed for "

    .line 13
    invoke-static {p0, p1}, Landroidx/appcompat/widget/b3;->e(Ljava/lang/String;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p0

    .line 14
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_8
    const-string p0, "selectionArgs not allowed for "

    .line 15
    invoke-static {p0, p1}, Landroidx/appcompat/widget/b3;->e(Ljava/lang/String;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p0

    .line 16
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_9
    const-string p0, "selection not allowed for "

    .line 17
    invoke-static {p0, p1}, Landroidx/appcompat/widget/b3;->e(Ljava/lang/String;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p0

    .line 18
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 0

    const-string p0, "p0"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p0, -0x1

    return p0
.end method
