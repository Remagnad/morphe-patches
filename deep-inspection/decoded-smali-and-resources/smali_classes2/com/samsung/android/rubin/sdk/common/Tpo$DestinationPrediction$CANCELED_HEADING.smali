.class final Lcom/samsung/android/rubin/sdk/common/Tpo$DestinationPrediction$CANCELED_HEADING;
.super Lcom/samsung/android/rubin/sdk/common/Tpo$DestinationPrediction;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/android/rubin/sdk/common/Tpo$DestinationPrediction;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "CANCELED_HEADING"
.end annotation


# instance fields
.field private final contractTpoContext:Lug/c;


# direct methods
.method public constructor <init>(Ljava/lang/String;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/samsung/android/rubin/sdk/common/Tpo$DestinationPrediction;-><init>(Ljava/lang/String;ILkotlin/jvm/internal/f;)V

    sget-object p1, Lug/c;->k0:Lug/c;

    iput-object p1, p0, Lcom/samsung/android/rubin/sdk/common/Tpo$DestinationPrediction$CANCELED_HEADING;->contractTpoContext:Lug/c;

    return-void
.end method


# virtual methods
.method public getContractTpoContext()Lug/c;
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/rubin/sdk/common/Tpo$DestinationPrediction$CANCELED_HEADING;->contractTpoContext:Lug/c;

    return-object p0
.end method
