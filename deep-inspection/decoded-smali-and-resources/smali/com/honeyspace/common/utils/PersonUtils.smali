.class public final Lcom/honeyspace/common/utils/PersonUtils;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final INSTANCE:Lcom/honeyspace/common/utils/PersonUtils;

.field private static final MAX_BBC_ID:I = 0xc7

.field private static final MIN_BBC_ID:I = 0xc3


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/common/utils/PersonUtils;

    invoke-direct {v0}, Lcom/honeyspace/common/utils/PersonUtils;-><init>()V

    sput-object v0, Lcom/honeyspace/common/utils/PersonUtils;->INSTANCE:Lcom/honeyspace/common/utils/PersonUtils;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final isBBCContainer(I)Z
    .locals 1

    const/16 p0, 0xc3

    const/4 v0, 0x0

    if-gt p0, p1, :cond_0

    const/16 p0, 0xc8

    if-ge p1, p0, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0
.end method

.method private final isSecureFolderId(I)Z
    .locals 0

    invoke-static {p1}, Lcom/samsung/android/knox/SemPersonaManager;->isSecureFolderId(I)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public final isWorkspaceUserId(Landroid/os/UserHandle;)Z
    .locals 2

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/honeyspace/sdk/UserHandleWrapper;->INSTANCE:Lcom/honeyspace/sdk/UserHandleWrapper;

    invoke-virtual {v0, p1}, Lcom/honeyspace/sdk/UserHandleWrapper;->getIdentifier(Landroid/os/UserHandle;)I

    move-result v0

    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v1

    invoke-static {v1, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    invoke-direct {p0, v0}, Lcom/honeyspace/common/utils/PersonUtils;->isSecureFolderId(I)Z

    move-result p1

    if-nez p1, :cond_0

    invoke-direct {p0, v0}, Lcom/honeyspace/common/utils/PersonUtils;->isBBCContainer(I)Z

    move-result p0

    if-nez p0, :cond_0

    sget-object p0, Lcom/honeyspace/common/utils/SemWrapper;->INSTANCE:Lcom/honeyspace/common/utils/SemWrapper;

    invoke-virtual {p0, v0}, Lcom/honeyspace/common/utils/SemWrapper;->isDualAppId(I)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
