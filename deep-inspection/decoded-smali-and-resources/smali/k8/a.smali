.class public final Lk8/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Landroid/content/ComponentName;

.field public final h:Ljava/lang/String;

.field public final i:Lcom/honeyspace/sdk/HoneySystemSource;

.field public final j:Ljava/lang/String;

.field public k:Landroid/graphics/Bitmap;

.field public final l:I


# direct methods
.method public constructor <init>(Landroid/content/ComponentName;Ljava/lang/String;Ljava/lang/String;Lcom/honeyspace/sdk/HoneySystemSource;)V
    .locals 1

    const-string v0, "honeySystemSource"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lk8/a;->e:Landroid/content/ComponentName;

    iput-object p2, p0, Lk8/a;->h:Ljava/lang/String;

    iput-object p4, p0, Lk8/a;->i:Lcom/honeyspace/sdk/HoneySystemSource;

    const-string p1, "DenyListIconInfo"

    iput-object p1, p0, Lk8/a;->j:Ljava/lang/String;

    sget-object p1, Lcom/honeyspace/sdk/source/entity/IconState;->SMARTSWITCH_DENYLIST_ICON_NONE_STORE:Lcom/honeyspace/sdk/source/entity/IconState;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/IconState;->getState()I

    move-result p2

    iput p2, p0, Lk8/a;->l:I

    const-string p2, "galaxy store"

    invoke-static {p3, p2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    sget-object p1, Lcom/honeyspace/sdk/source/entity/IconState;->SMARTSWITCH_DENYLIST_ICON_GALAXY_STORE:Lcom/honeyspace/sdk/source/entity/IconState;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/IconState;->getState()I

    move-result p1

    goto :goto_0

    :cond_0
    const-string p2, "playstore"

    invoke-static {p3, p2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    sget-object p1, Lcom/honeyspace/sdk/source/entity/IconState;->SMARTSWITCH_DENYLIST_ICON_PLAY_STORE:Lcom/honeyspace/sdk/source/entity/IconState;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/IconState;->getState()I

    move-result p1

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/IconState;->getState()I

    move-result p1

    :goto_0
    iput p1, p0, Lk8/a;->l:I

    return-void
.end method


# virtual methods
.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lk8/a;->j:Ljava/lang/String;

    return-object p0
.end method
