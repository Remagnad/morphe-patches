.class public final Lcom/honeyspace/common/ui/window/WindowType;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/common/ui/window/WindowType$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/common/ui/window/WindowType$Companion;

.field public static final TYPE_NAVIGATION_BAR:I = 0x7e3

.field public static final TYPE_TRANSIENT_LAUNCH_OVERLAY:I = 0xa48


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/common/ui/window/WindowType$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/common/ui/window/WindowType$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/common/ui/window/WindowType;->Companion:Lcom/honeyspace/common/ui/window/WindowType$Companion;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
