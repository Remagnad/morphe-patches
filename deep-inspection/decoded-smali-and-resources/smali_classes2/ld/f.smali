.class public abstract Lld/f;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Landroid/content/Context;

.field public h:Z

.field public i:Z

.field public j:Z

.field public final k:Ljava/util/concurrent/CopyOnWriteArraySet;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lld/f;->e:Landroid/content/Context;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lld/f;->j:Z

    new-instance p1, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {p1}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object p1, p0, Lld/f;->k:Ljava/util/concurrent/CopyOnWriteArraySet;

    return-void
.end method

.method public static c(Lcom/honeyspace/sdk/database/entity/ItemData;)Lcom/honeyspace/sdk/source/entity/ComponentKey;
    .locals 2

    const-string v0, "itemData"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/sdk/database/entity/ItemData;->getComponent()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {p0}, Lcom/honeyspace/sdk/database/entity/ItemData;->getComponent()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {p0}, Lcom/honeyspace/sdk/database/entity/ItemData;->getProfileId()I

    move-result p0

    invoke-direct {v0, v1, p0}, Lcom/honeyspace/sdk/source/entity/ComponentKey;-><init>(Ljava/lang/String;I)V

    move-object p0, v0

    :goto_0
    return-object p0
.end method


# virtual methods
.method public a()Ljava/util/concurrent/CopyOnWriteArraySet;
    .locals 0

    iget-object p0, p0, Lld/f;->k:Ljava/util/concurrent/CopyOnWriteArraySet;

    return-object p0
.end method

.method public final b(Landroid/content/ComponentName;)Lcom/honeyspace/sdk/source/entity/ComponentKey;
    .locals 2

    if-nez p1, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    new-instance p0, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v0

    const-string v1, "myUserHandle()"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, v0}, Lcom/honeyspace/sdk/source/entity/ComponentKey;-><init>(Landroid/content/ComponentName;Landroid/os/UserHandle;)V

    :goto_0
    return-object p0
.end method

.method public d(ZZ)V
    .locals 0

    iput-boolean p1, p0, Lld/f;->h:Z

    iput-boolean p2, p0, Lld/f;->i:Z

    return-void
.end method
