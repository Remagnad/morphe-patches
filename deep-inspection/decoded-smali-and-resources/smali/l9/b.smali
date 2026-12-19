.class public final Ll9/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Lf9/p1;

.field public final h:Lcom/honeyspace/sdk/HoneySystemSource;

.field public final i:Lcom/honeyspace/sdk/database/HoneyDataSource;

.field public final j:Lcom/honeyspace/sdk/HoneySharedData;

.field public final k:Lcom/honeyspace/sdk/source/PreferenceDataSource;

.field public final l:Lcom/honeyspace/common/di/HoneySpaceInfo;

.field public final m:Lf9/f;

.field public final n:Ljava/util/List;


# direct methods
.method public constructor <init>(Lf9/p1;Lcom/honeyspace/sdk/HoneySystemSource;Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/sdk/source/PreferenceDataSource;Lcom/honeyspace/common/di/HoneySpaceInfo;Lf9/f;)V
    .locals 1
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "searchableManager"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySystemSource"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeyDataSource"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySharedData"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "preferenceDataSource"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySpaceInfo"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "appGridManager"

    invoke-static {p7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ll9/b;->e:Lf9/p1;

    iput-object p2, p0, Ll9/b;->h:Lcom/honeyspace/sdk/HoneySystemSource;

    iput-object p3, p0, Ll9/b;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    iput-object p4, p0, Ll9/b;->j:Lcom/honeyspace/sdk/HoneySharedData;

    iput-object p5, p0, Ll9/b;->k:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    iput-object p6, p0, Ll9/b;->l:Lcom/honeyspace/common/di/HoneySpaceInfo;

    iput-object p7, p0, Ll9/b;->m:Lf9/f;

    const-string p1, "com.android.systemui"

    const-string p2, "com.samsung.android.app.contacts"

    const-string p3, "com.android.settings.intelligence"

    filled-new-array {p3, p1, p2}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Ll9/b;->n:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final a(Landroid/content/Context;Ljava/lang/String;Lg9/w;)Ljava/util/ArrayList;
    .locals 11

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "keyword"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "dataModelDependencies"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Ll9/a;

    new-instance v2, Lg9/g3;

    check-cast p3, Lgl/t;

    iget-object v3, p3, Lgl/t;->j0:Ljavax/inject/Provider;

    invoke-interface {v3}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lf9/k2;

    invoke-direct {v2, v3, p2}, Lg9/g3;-><init>(Lf9/k2;Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ll9/a;-><init>(Lg9/f0;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v1, Ll9/a;

    new-instance v10, Lg9/l1;

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    const-string p1, "context.contentResolver"

    invoke-static {v4, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v5, p0, Ll9/b;->h:Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-virtual {p3}, Lgl/t;->m0()Lf9/t0;

    move-result-object v6

    iget-object v7, p0, Ll9/b;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    iget-object v8, p0, Ll9/b;->m:Lf9/f;

    iget-object p0, p3, Lgl/t;->z0:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    move-object v9, p0

    check-cast v9, Lf9/r1;

    move-object v2, v10

    move-object v3, p2

    invoke-direct/range {v2 .. v9}, Lg9/l1;-><init>(Ljava/lang/String;Landroid/content/ContentResolver;Lcom/honeyspace/sdk/HoneySystemSource;Lf9/t0;Lcom/honeyspace/sdk/database/HoneyDataSource;Lf9/f;Lf9/r1;)V

    invoke-direct {v1, v10}, Ll9/a;-><init>(Lg9/f0;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method public final b(Lf9/c1;Ljava/lang/String;Landroid/content/ContentResolver;Landroid/content/pm/PackageManager;Lg9/w;)Lg9/f0;
    .locals 2

    iget-object v0, p1, Lf9/c1;->m:Luh/a;

    instance-of v1, v0, Lf9/y0;

    if-eqz v1, :cond_0

    iget-object p0, p1, Lf9/c1;->i:Landroid/app/SearchableInfo;

    if-eqz p0, :cond_b

    new-instance p4, Lg9/y2;

    invoke-direct {p4, p1, p2, p0, p3}, Lg9/y2;-><init>(Lf9/c1;Ljava/lang/String;Landroid/app/SearchableInfo;Landroid/content/ContentResolver;)V

    goto/16 :goto_1

    :cond_0
    instance-of v1, v0, Lf9/z0;

    if-eqz v1, :cond_1

    new-instance p4, Lg9/x2;

    invoke-direct {p4, p1, p2, p3}, Lg9/x2;-><init>(Lf9/c1;Ljava/lang/String;Landroid/content/ContentResolver;)V

    goto/16 :goto_1

    :cond_1
    instance-of v1, v0, Lf9/a1;

    if-eqz v1, :cond_2

    new-instance p0, Lg9/z2;

    invoke-direct {p0, p1, p2, p3, p4}, Lg9/z2;-><init>(Lf9/c1;Ljava/lang/String;Landroid/content/ContentResolver;Landroid/content/pm/PackageManager;)V

    move-object p4, p0

    goto/16 :goto_1

    :cond_2
    instance-of p3, v0, Lf9/x0;

    if-eqz p3, :cond_c

    new-instance p3, Ljava/lang/StringBuilder;

    const-string p4, "getBuiltInEngine: "

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, p1, Lf9/c1;->a:Ljava/lang/String;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p0, p3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result p3

    sparse-switch p3, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-string p0, "com.iloen.melon/"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    goto/16 :goto_0

    :cond_3
    new-instance p4, Lg9/l2;

    invoke-direct {p4, p2}, Lg9/l2;-><init>(Ljava/lang/String;)V

    goto/16 :goto_1

    :sswitch_1
    const-string p0, "BRANCH"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4

    goto/16 :goto_0

    :cond_4
    new-instance p4, Lg9/w1;

    invoke-direct {p4, p2}, Lg9/w1;-><init>(Ljava/lang/String;)V

    goto/16 :goto_1

    :sswitch_2
    const-string p0, "com.android.vending/"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5

    goto/16 :goto_0

    :cond_5
    new-instance p4, Lg9/k0;

    invoke-direct {p4, p2}, Lg9/k0;-><init>(Ljava/lang/String;)V

    goto :goto_1

    :sswitch_3
    const-string p0, "com.spotify.music/"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_6

    goto :goto_0

    :cond_6
    new-instance p4, Lg9/x2;

    check-cast p5, Lgl/t;

    iget-object p0, p5, Lgl/t;->s0:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lf9/c2;

    invoke-direct {p4, p2, p0}, Lg9/x2;-><init>(Ljava/lang/String;Lf9/c2;)V

    goto :goto_1

    :sswitch_4
    const-string p0, "com.netflix.mediaclient"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_7

    goto :goto_0

    :cond_7
    new-instance p4, Lg9/q2;

    check-cast p5, Lgl/t;

    iget-object p0, p5, Lgl/t;->r0:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lf9/l0;

    invoke-direct {p4, p2, p0}, Lg9/q2;-><init>(Ljava/lang/String;Lf9/l0;)V

    goto :goto_1

    :sswitch_5
    const-string p0, "com.google.android.youtube/"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_8

    goto :goto_0

    :cond_8
    new-instance p4, Lg9/k3;

    invoke-direct {p4, p2}, Lg9/k3;-><init>(Ljava/lang/String;)V

    goto :goto_1

    :sswitch_6
    const-string p0, "WEB_SEARCH"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_9

    goto :goto_0

    :cond_9
    new-instance p4, Lg9/h3;

    invoke-direct {p4, p2}, Lg9/h3;-><init>(Ljava/lang/String;)V

    goto :goto_1

    :sswitch_7
    const-string p3, "com.sec.android.app.samsungapps/com.sec.android.app.samsungapps.SamsungAppsMainActivity"

    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_a

    goto :goto_0

    :cond_a
    new-instance p4, Lg9/n0;

    iget-object p0, p0, Ll9/b;->h:Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-direct {p4, p2, p0}, Lg9/n0;-><init>(Ljava/lang/String;Lcom/honeyspace/sdk/HoneySystemSource;)V

    goto :goto_1

    :cond_b
    :goto_0
    const/4 p4, 0x0

    :goto_1
    return-object p4

    :cond_c
    new-instance p0, Landroidx/fragment/app/y;

    invoke-direct {p0}, Landroidx/fragment/app/y;-><init>()V

    throw p0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x3704455d -> :sswitch_7
        -0x98dbaed -> :sswitch_6
        0x49d5bb3 -> :sswitch_5
        0x1dd9a466 -> :sswitch_4
        0x6d0db46b -> :sswitch_3
        0x7179b41e -> :sswitch_2
        0x754219a2 -> :sswitch_1
        0x7f982de2 -> :sswitch_0
    .end sparse-switch
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    const-string p0, "SearchWorkerProvider"

    return-object p0
.end method
