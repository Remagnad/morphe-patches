.class final Lcom/samsung/android/rubin/sdk/common/Tpo$CaringChildren$FINISH_CARING_CHILDREN;
.super Lcom/samsung/android/rubin/sdk/common/Tpo$CaringChildren;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/android/rubin/sdk/common/Tpo$CaringChildren;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "FINISH_CARING_CHILDREN"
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

    invoke-direct {p0, p1, p2, v0}, Lcom/samsung/android/rubin/sdk/common/Tpo$CaringChildren;-><init>(Ljava/lang/String;ILkotlin/jvm/internal/f;)V

    sget-object p1, Lug/c;->c1:Lug/c;

    iput-object p1, p0, Lcom/samsung/android/rubin/sdk/common/Tpo$CaringChildren$FINISH_CARING_CHILDREN;->contractTpoContext:Lug/c;

    return-void
.end method


# virtual methods
.method public getContractTpoContext()Lug/c;
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/rubin/sdk/common/Tpo$CaringChildren$FINISH_CARING_CHILDREN;->contractTpoContext:Lug/c;

    return-object p0
.end method
