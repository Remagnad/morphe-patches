.class public final Lcom/honeyspace/ui/common/dump/EngineeringMode;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final GOOGLE_APPROVAL_KEY:Ljava/lang/String; = "--google"

.field public static final INSTANCE:Lcom/honeyspace/ui/common/dump/EngineeringMode;

.field private static final MODE_ALLOW_GET_GA_SCREENSHOT:I = 0x31


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/ui/common/dump/EngineeringMode;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/dump/EngineeringMode;-><init>()V

    sput-object v0, Lcom/honeyspace/ui/common/dump/EngineeringMode;->INSTANCE:Lcom/honeyspace/ui/common/dump/EngineeringMode;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final isAllowed(Landroid/content/Context;)Z
    .locals 0

    const-string p0, "context"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/samsung/android/service/EngineeringMode/EngineeringModeManager;

    invoke-direct {p0, p1}, Lcom/samsung/android/service/EngineeringMode/EngineeringModeManager;-><init>(Landroid/content/Context;)V

    invoke-virtual {p0}, Lcom/samsung/android/service/EngineeringMode/EngineeringModeManager;->isConnected()Z

    move-result p1

    if-eqz p1, :cond_0

    const/16 p1, 0x31

    invoke-virtual {p0, p1}, Lcom/samsung/android/service/EngineeringMode/EngineeringModeManager;->getStatus(I)I

    move-result p0

    const/4 p1, 0x1

    if-ne p0, p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
