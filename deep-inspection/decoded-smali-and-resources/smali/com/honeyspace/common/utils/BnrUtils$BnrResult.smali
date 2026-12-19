.class public final Lcom/honeyspace/common/utils/BnrUtils$BnrResult;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/common/utils/BnrUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "BnrResult"
.end annotation


# instance fields
.field private errorCode:I

.field private fileLength:J

.field private isSecondRestore:Z

.field private result:I


# direct methods
.method public constructor <init>(IIJZ)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput p1, p0, Lcom/honeyspace/common/utils/BnrUtils$BnrResult;->result:I

    .line 3
    iput p2, p0, Lcom/honeyspace/common/utils/BnrUtils$BnrResult;->errorCode:I

    .line 4
    iput-wide p3, p0, Lcom/honeyspace/common/utils/BnrUtils$BnrResult;->fileLength:J

    .line 5
    iput-boolean p5, p0, Lcom/honeyspace/common/utils/BnrUtils$BnrResult;->isSecondRestore:Z

    return-void
.end method

.method public synthetic constructor <init>(IIJZILkotlin/jvm/internal/f;)V
    .locals 6

    and-int/lit8 p6, p6, 0x8

    if-eqz p6, :cond_0

    const/4 p5, 0x0

    :cond_0
    move v5, p5

    move-object v0, p0

    move v1, p1

    move v2, p2

    move-wide v3, p3

    .line 6
    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/common/utils/BnrUtils$BnrResult;-><init>(IIJZ)V

    return-void
.end method


# virtual methods
.method public final getErrorCode()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/common/utils/BnrUtils$BnrResult;->errorCode:I

    return p0
.end method

.method public final getFileLength()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/common/utils/BnrUtils$BnrResult;->fileLength:J

    return-wide v0
.end method

.method public final getResult()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/common/utils/BnrUtils$BnrResult;->result:I

    return p0
.end method

.method public final isSecondRestore()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/common/utils/BnrUtils$BnrResult;->isSecondRestore:Z

    return p0
.end method

.method public final setErrorCode(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/common/utils/BnrUtils$BnrResult;->errorCode:I

    return-void
.end method

.method public final setFileLength(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/common/utils/BnrUtils$BnrResult;->fileLength:J

    return-void
.end method

.method public final setResult(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/common/utils/BnrUtils$BnrResult;->result:I

    return-void
.end method

.method public final setSecondRestore(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/common/utils/BnrUtils$BnrResult;->isSecondRestore:Z

    return-void
.end method
