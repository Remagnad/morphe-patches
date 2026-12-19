.class public Lcom/honeyspace/sdk/database/entity/ItemDataWithMultiDisplayPosition;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private multiDisplayPosition:Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final getMultiDisplayPosition()Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/database/entity/ItemDataWithMultiDisplayPosition;->multiDisplayPosition:Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    return-object p0
.end method

.method public final setMultiDisplayPosition(Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/sdk/database/entity/ItemDataWithMultiDisplayPosition;->multiDisplayPosition:Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    return-void
.end method
