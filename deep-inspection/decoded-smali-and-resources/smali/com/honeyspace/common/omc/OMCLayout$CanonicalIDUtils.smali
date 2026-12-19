.class public final Lcom/honeyspace/common/omc/OMCLayout$CanonicalIDUtils;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/common/omc/OMCLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "CanonicalIDUtils"
.end annotation


# instance fields
.field private final tag:Ljava/lang/String;

.field final synthetic this$0:Lcom/honeyspace/common/omc/OMCLayout;


# direct methods
.method public constructor <init>(Lcom/honeyspace/common/omc/OMCLayout;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/common/omc/OMCLayout$CanonicalIDUtils;->this$0:Lcom/honeyspace/common/omc/OMCLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string p1, "CanonicalIDUtils"

    iput-object p1, p0, Lcom/honeyspace/common/omc/OMCLayout$CanonicalIDUtils;->tag:Ljava/lang/String;

    return-void
.end method

.method private final getReadableSlotName(I)Ljava/lang/String;
    .locals 0

    if-nez p1, :cond_0

    const-string p0, ""

    goto :goto_0

    :cond_0
    add-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method private final getSlotIndex()I
    .locals 1

    invoke-static {}, Landroid/telephony/SubscriptionManager;->getDefaultSubscriptionId()I

    move-result p0

    const/4 v0, -0x1

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {p0}, Landroid/telephony/SubscriptionManager;->getSlotIndex(I)I

    move-result v0

    :goto_0
    return v0
.end method


# virtual methods
.method public final getCanonicalID()Ljava/lang/String;
    .locals 3

    invoke-direct {p0}, Lcom/honeyspace/common/omc/OMCLayout$CanonicalIDUtils;->getSlotIndex()I

    move-result v0

    const/4 v1, -0x1

    const-string v2, ""

    if-ne v0, v1, :cond_0

    const-string v0, "SlotIndex is invalid"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-object v2

    :cond_0
    invoke-direct {p0, v0}, Lcom/honeyspace/common/omc/OMCLayout$CanonicalIDUtils;->getReadableSlotName(I)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "persist.sys.sec_cid"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v2}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "get(\n                PER\u2026         \"\"\n            )"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/omc/OMCLayout$CanonicalIDUtils;->tag:Ljava/lang/String;

    return-object p0
.end method
