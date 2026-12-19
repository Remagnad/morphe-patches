.class public final synthetic Lcom/honeyspace/common/utils/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/samsung/android/desktopmode/SemDesktopModeManager$DesktopModeListener;


# instance fields
.field public final synthetic a:Lkotlinx/coroutines/channels/ProducerScope;

.field public final synthetic b:Lcom/honeyspace/common/utils/ClassicDexModeHelper;


# direct methods
.method public synthetic constructor <init>(Lkotlinx/coroutines/channels/ProducerScope;Lcom/honeyspace/common/utils/ClassicDexModeHelper;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/common/utils/a;->a:Lkotlinx/coroutines/channels/ProducerScope;

    iput-object p2, p0, Lcom/honeyspace/common/utils/a;->b:Lcom/honeyspace/common/utils/ClassicDexModeHelper;

    return-void
.end method


# virtual methods
.method public final onDesktopModeStateChanged(Lcom/samsung/android/desktopmode/SemDesktopModeState;)V
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/common/utils/a;->a:Lkotlinx/coroutines/channels/ProducerScope;

    iget-object p0, p0, Lcom/honeyspace/common/utils/a;->b:Lcom/honeyspace/common/utils/ClassicDexModeHelper;

    invoke-static {v0, p0, p1}, Lcom/honeyspace/common/utils/ClassicDexModeHelper$dexModeState$1;->a(Lkotlinx/coroutines/channels/ProducerScope;Lcom/honeyspace/common/utils/ClassicDexModeHelper;Lcom/samsung/android/desktopmode/SemDesktopModeState;)V

    return-void
.end method
