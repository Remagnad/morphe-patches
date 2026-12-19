.class final synthetic Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory$createScreenBasedInputConsumer$1;
.super Lkotlin/jvm/internal/j;
.source "SourceFile"

# interfaces
.implements Lum/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory;->createScreenBasedInputConsumer(Ljava/util/Map;)Lcom/honeyspace/gesture/inputconsumer/InputConsumer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1001
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/j;",
        "Lum/a;"
    }
.end annotation


# direct methods
.method public constructor <init>(Ljava/lang/Object;)V
    .locals 6

    const/4 v1, 0x0

    const-class v3, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;

    const-string v4, "isBindOverlayWindow"

    const-string v5, "isBindOverlayWindow()Z"

    move-object v0, p0

    move-object v2, p1

    invoke-direct/range {v0 .. v5}, Lkotlin/jvm/internal/j;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Boolean;
    .locals 0

    .line 1
    iget-object p0, p0, Lkotlin/jvm/internal/c;->receiver:Ljava/lang/Object;

    check-cast p0, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->isBindOverlayWindow()Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 2
    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerFactory$createScreenBasedInputConsumer$1;->invoke()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
