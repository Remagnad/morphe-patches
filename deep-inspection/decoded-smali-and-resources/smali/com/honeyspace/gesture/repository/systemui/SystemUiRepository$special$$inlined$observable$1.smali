.class public final Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository$special$$inlined$observable$1;
.super Lxm/b;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;-><init>(Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/sdk/source/OverviewEventSource;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lxm/b;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;)V
    .locals 0

    iput-object p2, p0, Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository$special$$inlined$observable$1;->this$0:Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;

    invoke-direct {p0, p1}, Lxm/b;-><init>(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public afterChange(Lbn/o;Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lbn/o;",
            "Ljava/lang/Long;",
            "Ljava/lang/Long;",
            ")V"
        }
    .end annotation

    const-string v0, "property"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->longValue()J

    iget-object p0, p0, Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository$special$$inlined$observable$1;->this$0:Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;

    invoke-static {p0, v0, v1}, Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;->access$asStateString(Lcom/honeyspace/gesture/repository/systemui/SystemUiRepository;J)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "systemUiFlags: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method
