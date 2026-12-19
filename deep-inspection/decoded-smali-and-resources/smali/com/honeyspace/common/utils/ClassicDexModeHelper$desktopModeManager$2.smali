.class final Lcom/honeyspace/common/utils/ClassicDexModeHelper$desktopModeManager$2;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/common/utils/ClassicDexModeHelper;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/common/utils/DisplayHelper;)V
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
.field final synthetic this$0:Lcom/honeyspace/common/utils/ClassicDexModeHelper;


# direct methods
.method public constructor <init>(Lcom/honeyspace/common/utils/ClassicDexModeHelper;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/common/utils/ClassicDexModeHelper$desktopModeManager$2;->this$0:Lcom/honeyspace/common/utils/ClassicDexModeHelper;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Lcom/samsung/android/desktopmode/SemDesktopModeManager;
    .locals 2

    .line 2
    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_DESKTOP_MODE()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 3
    iget-object p0, p0, Lcom/honeyspace/common/utils/ClassicDexModeHelper$desktopModeManager$2;->this$0:Lcom/honeyspace/common/utils/ClassicDexModeHelper;

    invoke-static {p0}, Lcom/honeyspace/common/utils/ClassicDexModeHelper;->access$getContext$p(Lcom/honeyspace/common/utils/ClassicDexModeHelper;)Landroid/content/Context;

    move-result-object p0

    .line 4
    const-class v0, Lcom/samsung/android/desktopmode/SemDesktopModeManager;

    invoke-static {p0, v0}, Ln0/g;->d(Landroid/content/Context;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 5
    check-cast p0, Lcom/samsung/android/desktopmode/SemDesktopModeManager;

    goto :goto_0

    .line 6
    :cond_0
    const-class p0, Lcom/samsung/android/desktopmode/SemDesktopModeManager;

    invoke-static {p0}, Lkotlin/jvm/internal/a0;->a(Ljava/lang/Class;)Lkotlin/jvm/internal/e;

    move-result-object p0

    .line 7
    invoke-virtual {p0}, Lkotlin/jvm/internal/e;->b()Ljava/lang/String;

    move-result-object p0

    const-string v0, "Cannot find system service "

    const-string v1, "."

    .line 8
    invoke-static {v0, p0, v1}, Landroid/support/v4/media/e;->r(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 9
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/common/utils/ClassicDexModeHelper$desktopModeManager$2;->invoke()Lcom/samsung/android/desktopmode/SemDesktopModeManager;

    move-result-object p0

    return-object p0
.end method
