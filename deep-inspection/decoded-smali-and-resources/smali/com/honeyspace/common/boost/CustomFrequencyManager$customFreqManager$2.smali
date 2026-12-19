.class final Lcom/honeyspace/common/boost/CustomFrequencyManager$customFreqManager$2;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/common/boost/CustomFrequencyManager;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/k;",
        "Lum/a;"
    }
.end annotation


# instance fields
.field final synthetic $context:Landroid/content/Context;

.field final synthetic this$0:Lcom/honeyspace/common/boost/CustomFrequencyManager;


# direct methods
.method public constructor <init>(Lcom/honeyspace/common/boost/CustomFrequencyManager;Landroid/content/Context;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/common/boost/CustomFrequencyManager$customFreqManager$2;->this$0:Lcom/honeyspace/common/boost/CustomFrequencyManager;

    iput-object p2, p0, Lcom/honeyspace/common/boost/CustomFrequencyManager$customFreqManager$2;->$context:Landroid/content/Context;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/common/boost/CustomFrequencyManager$customFreqManager$2;->invoke()V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final invoke()V
    .locals 1

    .line 2
    iget-object v0, p0, Lcom/honeyspace/common/boost/CustomFrequencyManager$customFreqManager$2;->this$0:Lcom/honeyspace/common/boost/CustomFrequencyManager;

    iget-object p0, p0, Lcom/honeyspace/common/boost/CustomFrequencyManager$customFreqManager$2;->$context:Landroid/content/Context;

    invoke-static {v0, p0}, Lcom/honeyspace/common/boost/CustomFrequencyManager;->access$getSystemService(Lcom/honeyspace/common/boost/CustomFrequencyManager;Landroid/content/Context;)V

    return-void
.end method
