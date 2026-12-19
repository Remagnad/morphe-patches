.class public final Lcom/honeyspace/ui/common/wrapper/PowerManagerWrapper;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/wrapper/PowerManagerWrapper$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/ui/common/wrapper/PowerManagerWrapper$Companion;

.field private static final GO_TO_SLEEP_REASON_DOUBLE_TAP:I = 0x17


# instance fields
.field private final powerManager:Landroid/os/PowerManager;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/ui/common/wrapper/PowerManagerWrapper$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/wrapper/PowerManagerWrapper$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/wrapper/PowerManagerWrapper;->Companion:Lcom/honeyspace/ui/common/wrapper/PowerManagerWrapper$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/os/PowerManager;)V
    .locals 1

    const-string v0, "powerManager"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/wrapper/PowerManagerWrapper;->powerManager:Landroid/os/PowerManager;

    return-void
.end method


# virtual methods
.method public final goToSleep()V
    .locals 4

    iget-object p0, p0, Lcom/honeyspace/ui/common/wrapper/PowerManagerWrapper;->powerManager:Landroid/os/PowerManager;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    const/16 v2, 0x17

    const/4 v3, 0x0

    invoke-virtual {p0, v0, v1, v2, v3}, Landroid/os/PowerManager;->semGoToSleep(JII)V

    return-void
.end method
