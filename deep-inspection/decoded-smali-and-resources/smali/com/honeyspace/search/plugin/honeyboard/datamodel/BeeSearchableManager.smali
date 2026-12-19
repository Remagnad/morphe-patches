.class public final Lcom/honeyspace/search/plugin/honeyboard/datamodel/BeeSearchableManager;
.super Lf9/p1;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0, v0, v0}, Lf9/p1;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/HoneySystemSource;Lf9/q1;Lh9/b;)V

    return-void
.end method


# virtual methods
.method public getActiveSearchableFor(Ljava/lang/String;)Lf9/c1;
    .locals 1

    const-string v0, "informantKey"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lf9/p1;->getCandidateSearchableList()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lf9/c1;

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lf9/p1;->getValidChecker()Lf9/b1;

    move-result-object p0

    invoke-virtual {p1, p0}, Lf9/c1;->i(Lf9/b1;)Z

    move-result p0

    if-nez p0, :cond_1

    return-object v0

    :cond_0
    move-object p1, v0

    :cond_1
    return-object p1
.end method

.method public getCandidateSearchable()Ljava/util/Map;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lf9/c1;",
            ">;"
        }
    .end annotation

    const-string v0, "getCandidateSearchable"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static {}, Len/d;->a()J

    move-result-wide v0

    const/4 v2, 0x2

    new-array v3, v2, [Lf9/c1;

    new-instance v4, Lf9/w0;

    const-string v5, "com.samsung.android.app.contacts"

    invoke-direct {v4, v5}, Lf9/w0;-><init>(Ljava/lang/String;)V

    const-string v6, "com.samsung.android.devicesearch.contacts"

    iput-object v6, v4, Lf9/c1;->k:Ljava/lang/String;

    sget-object v6, Lf9/z0;->t:Lf9/z0;

    iput-object v6, v4, Lf9/c1;->m:Luh/a;

    new-instance v6, Landroid/content/Intent;

    const-string v7, "android.intent.action.SEARCH"

    invoke-direct {v6, v7}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v7, "com.samsung.android.app.contacts/com.samsung.android.contacts.search.activity.ContactSearchActivity"

    invoke-static {v7}, Landroid/content/ComponentName;->unflattenFromString(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    iput-object v6, v4, Lf9/c1;->n:Landroid/content/Intent;

    new-instance v6, Landroid/content/ComponentName;

    const-string v7, "com.samsung.android.contacts.contactslist.PeopleActivity"

    invoke-direct {v6, v5, v7}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v6, v4, Lf9/c1;->f:Landroid/content/ComponentName;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    new-instance v4, Lf9/w0;

    const-string v6, "com.sec.android.gallery3d"

    invoke-direct {v4, v6, v2}, Lf9/w0;-><init>(Ljava/lang/String;I)V

    const-string v2, "com.samsung.android.gallery.app.activity.external.GalleryExternalActivity"

    iput-object v2, v4, Lf9/c1;->e:Ljava/lang/String;

    const-string v2, "com.sec.android.gallery3d.provider.GallerySearchProvider"

    iput-object v2, v4, Lf9/c1;->k:Ljava/lang/String;

    sget-object v2, Lf9/y0;->t:Lf9/y0;

    iput-object v2, v4, Lf9/c1;->m:Luh/a;

    new-instance v2, Landroid/content/ComponentName;

    const-string v7, "com.samsung.android.gallery.app.activity.GalleryActivity"

    invoke-direct {v2, v6, v7}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v2, v4, Lf9/c1;->f:Landroid/content/ComponentName;

    const/4 v2, 0x1

    aput-object v4, v3, v2

    invoke-static {v3}, Luh/a;->Q([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v3

    new-instance v4, Lf9/w0;

    const-string v6, "com.netflix.mediaclient"

    invoke-direct {v4, v6, v2}, Lf9/w0;-><init>(Ljava/lang/String;I)V

    const-string v7, "Y29tLm5ldGZsaXgubWVkaWFjbGllbnQ="

    invoke-static {v7, v5}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v7

    const-string v8, "decode(encoded, Base64.DEFAULT)"

    invoke-static {v7, v8}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v9, Ljava/lang/String;

    sget-object v10, Ldn/a;->a:Ljava/nio/charset/Charset;

    invoke-direct {v9, v7, v10}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    iput-object v9, v4, Lf9/c1;->d:Ljava/lang/String;

    new-instance v7, Landroid/content/ComponentName;

    const-string v9, "com.netflix.mediaclient.ui.launch.UIWebViewActivity"

    invoke-direct {v7, v6, v9}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v7, v4, Lf9/c1;->f:Landroid/content/ComponentName;

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v4, Lf9/w0;

    const-string v6, "com.iloen.melon/"

    invoke-direct {v4, v6, v2}, Lf9/w0;-><init>(Ljava/lang/String;I)V

    const-string v2, "Y29tLmlsb2VuLm1lbG9u"

    invoke-static {v2, v5}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v2

    invoke-static {v2, v8}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v5, Ljava/lang/String;

    invoke-direct {v5, v2, v10}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    iput-object v5, v4, Lf9/c1;->d:Ljava/lang/String;

    new-instance v2, Landroid/content/ComponentName;

    const-string v5, "com.iloen.melon"

    const-string v6, "com.iloen.melon.MusicBrowserActivity"

    invoke-direct {v2, v5, v6}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v2, v4, Lf9/c1;->f:Landroid/content/ComponentName;

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-static {v0, v1}, Len/e;->a(J)J

    move-result-wide v0

    invoke-static {v0, v1}, Len/a;->f(J)Ljava/lang/String;

    move-result-object v0

    const-string v1, "getCandidateSearchable: takes "

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "result : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/16 p0, 0xa

    invoke-static {v3, p0}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result p0

    invoke-static {p0}, Lzn/a;->Q(I)I

    move-result p0

    const/16 v0, 0x10

    if-ge p0, v0, :cond_0

    move p0, v0

    :cond_0
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0, p0}, Ljava/util/LinkedHashMap;-><init>(I)V

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lf9/c1;

    iget-object v2, v2, Lf9/c1;->a:Ljava/lang/String;

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    const-string p0, "BeeSearchableManager"

    return-object p0
.end method

.method public initCandidateSearchableList(Lkotlinx/coroutines/CoroutineScope;)V
    .locals 0

    invoke-virtual {p0}, Lcom/honeyspace/search/plugin/honeyboard/datamodel/BeeSearchableManager;->getCandidateSearchable()Ljava/util/Map;

    move-result-object p1

    invoke-virtual {p0, p1}, Lf9/p1;->setCandidateSearchableList(Ljava/util/Map;)V

    return-void
.end method
