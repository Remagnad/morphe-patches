.class final Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator$windowContext$2;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;)V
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
.field final synthetic this$0:Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;


# direct methods
.method public constructor <init>(Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator$windowContext$2;->this$0:Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Landroid/content/Context;
    .locals 3

    .line 2
    iget-object v0, p0, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator$windowContext$2;->this$0:Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;

    invoke-static {v0}, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;->access$getContext$p(Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;)Landroid/content/Context;

    move-result-object v0

    const-class v1, Landroid/hardware/display/DisplayManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/display/DisplayManager;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    move-result-object v0

    .line 3
    iget-object p0, p0, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator$windowContext$2;->this$0:Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;

    invoke-static {p0}, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;->access$getContext$p(Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator;)Landroid/content/Context;

    move-result-object p0

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Landroid/content/Context;->createWindowContext(Landroid/view/Display;ILandroid/os/Bundle;)Landroid/content/Context;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/gesture/recentinteraction/LeashSizeCalculator$windowContext$2;->invoke()Landroid/content/Context;

    move-result-object p0

    return-object p0
.end method
