.class public final Lh8/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Ljava/lang/String;

.field public final h:Ljava/util/HashMap;

.field public final i:Ljava/util/ArrayList;

.field public final j:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 3
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "HoneyInfoMapper"

    iput-object v0, p0, Lh8/c;->e:Ljava/lang/String;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lh8/c;->h:Ljava/util/HashMap;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lh8/c;->i:Ljava/util/ArrayList;

    const-string v1, "persist.debug.homestar.honeyplugin"

    const-string v2, ""

    invoke-static {v1, v2}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lh8/c;->j:Ljava/lang/String;

    sget-object p0, Lcom/honeyspace/sdk/HoneyType;->APPLIST:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {p0}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method


# virtual methods
.method public final a(Lcom/honeyspace/sdk/HoneyInfo;)Lcom/honeyspace/sdk/HoneyInfo;
    .locals 7

    const-string v0, "honeyInfo"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lh8/c;->j:Ljava/lang/String;

    const-string v1, "testReferencePackage"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_1

    const-string v1, "null"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lh8/c;->i:Ljava/util/ArrayList;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/HoneyInfo;->getType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v2, 0x0

    iget-object v3, p0, Lh8/c;->j:Ljava/lang/String;

    const/4 v4, 0x0

    const/4 v5, 0x5

    const/4 v6, 0x0

    move-object v1, p1

    invoke-static/range {v1 .. v6}, Lcom/honeyspace/sdk/HoneyInfo;->copy$default(Lcom/honeyspace/sdk/HoneyInfo;Lcom/honeyspace/sdk/Honey;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lcom/honeyspace/sdk/HoneyInfo;

    move-result-object p0

    return-object p0

    :cond_1
    iget-object p0, p0, Lh8/c;->h:Ljava/util/HashMap;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/HoneyInfo;->getType()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p1}, Lcom/honeyspace/sdk/HoneyInfo;->getType()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    move-object v2, p0

    check-cast v2, Ljava/lang/String;

    if-eqz v2, :cond_2

    const/4 v1, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x5

    const/4 v5, 0x0

    move-object v0, p1

    invoke-static/range {v0 .. v5}, Lcom/honeyspace/sdk/HoneyInfo;->copy$default(Lcom/honeyspace/sdk/HoneyInfo;Lcom/honeyspace/sdk/Honey;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lcom/honeyspace/sdk/HoneyInfo;

    move-result-object p0

    return-object p0

    :cond_2
    return-object p1
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lh8/c;->e:Ljava/lang/String;

    return-object p0
.end method
