.class final Lcom/honeyspace/common/utils/ClassicDexModeHelper$dexModeState$1$1;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/common/utils/ClassicDexModeHelper$dexModeState$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
.field final synthetic $listener:Lcom/samsung/android/desktopmode/SemDesktopModeManager$DesktopModeListener;

.field final synthetic this$0:Lcom/honeyspace/common/utils/ClassicDexModeHelper;


# direct methods
.method public constructor <init>(Lcom/honeyspace/common/utils/ClassicDexModeHelper;Lcom/samsung/android/desktopmode/SemDesktopModeManager$DesktopModeListener;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/common/utils/ClassicDexModeHelper$dexModeState$1$1;->this$0:Lcom/honeyspace/common/utils/ClassicDexModeHelper;

    iput-object p2, p0, Lcom/honeyspace/common/utils/ClassicDexModeHelper$dexModeState$1$1;->$listener:Lcom/samsung/android/desktopmode/SemDesktopModeManager$DesktopModeListener;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/common/utils/ClassicDexModeHelper$dexModeState$1$1;->invoke()V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final invoke()V
    .locals 1

    .line 2
    iget-object v0, p0, Lcom/honeyspace/common/utils/ClassicDexModeHelper$dexModeState$1$1;->this$0:Lcom/honeyspace/common/utils/ClassicDexModeHelper;

    invoke-static {v0}, Lcom/honeyspace/common/utils/ClassicDexModeHelper;->access$getDesktopModeManager(Lcom/honeyspace/common/utils/ClassicDexModeHelper;)Lcom/samsung/android/desktopmode/SemDesktopModeManager;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/honeyspace/common/utils/ClassicDexModeHelper$dexModeState$1$1;->$listener:Lcom/samsung/android/desktopmode/SemDesktopModeManager$DesktopModeListener;

    invoke-virtual {v0, p0}, Lcom/samsung/android/desktopmode/SemDesktopModeManager;->unregisterListener(Lcom/samsung/android/desktopmode/SemDesktopModeManager$DesktopModeListener;)V

    :cond_0
    return-void
.end method
