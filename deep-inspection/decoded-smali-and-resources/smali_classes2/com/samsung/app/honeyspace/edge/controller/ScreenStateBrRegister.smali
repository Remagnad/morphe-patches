.class public Lcom/samsung/app/honeyspace/edge/controller/ScreenStateBrRegister;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/app/honeyspace/edge/controller/ScreenStateBrRegister$ScreenStateBrReceiver;
    }
.end annotation


# static fields
.field private static final sScreenStateAction:[Ljava/lang/String;


# direct methods
.method public static constructor <clinit>()V
    .locals 4

    const-string v0, "android.intent.action.DREAMING_STARTED"

    const-string v1, "android.intent.action.DREAMING_STOPPED"

    const-string v2, "android.intent.action.SCREEN_ON"

    const-string v3, "android.intent.action.SCREEN_OFF"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/samsung/app/honeyspace/edge/controller/ScreenStateBrRegister;->sScreenStateAction:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private getDelegationManager(Landroid/content/Context;)Lcom/samsung/android/sepunion/SemEventDelegationManager;
    .locals 0

    const-string p0, "semeventdelegator"

    invoke-virtual {p1, p0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/samsung/android/sepunion/SemEventDelegationManager;

    return-object p0
.end method

.method private getPendingIntent(Landroid/content/Context;Ljava/lang/String;)Landroid/app/PendingIntent;
    .locals 1

    new-instance p0, Landroid/content/Intent;

    const-class v0, Lcom/samsung/app/honeyspace/edge/controller/ScreenStateBrRegister$ScreenStateBrReceiver;

    invoke-direct {p0, p1, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const/4 p2, 0x0

    const/high16 v0, 0xa000000

    invoke-static {p1, p2, p0, v0}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public registerScreenStateBr(Landroid/content/Context;)V
    .locals 6

    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/ScreenStateBrRegister;->getDelegationManager(Landroid/content/Context;)Lcom/samsung/android/sepunion/SemEventDelegationManager;

    move-result-object v0

    sget-object v1, Lcom/samsung/app/honeyspace/edge/controller/ScreenStateBrRegister;->sScreenStateAction:[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_0

    aget-object v4, v1, v3

    new-instance v5, Landroid/content/IntentFilter;

    invoke-direct {v5, v4}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, p1, v4}, Lcom/samsung/app/honeyspace/edge/controller/ScreenStateBrRegister;->getPendingIntent(Landroid/content/Context;Ljava/lang/String;)Landroid/app/PendingIntent;

    move-result-object v4

    invoke-virtual {v0, v5, v4}, Lcom/samsung/android/sepunion/SemEventDelegationManager;->registerIntentFilter(Landroid/content/IntentFilter;Landroid/app/PendingIntent;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public unregisterScreenStateBr(Landroid/content/Context;)V
    .locals 6

    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/ScreenStateBrRegister;->getDelegationManager(Landroid/content/Context;)Lcom/samsung/android/sepunion/SemEventDelegationManager;

    move-result-object v0

    sget-object v1, Lcom/samsung/app/honeyspace/edge/controller/ScreenStateBrRegister;->sScreenStateAction:[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_0

    aget-object v4, v1, v3

    new-instance v5, Landroid/content/IntentFilter;

    invoke-direct {v5, v4}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, p1, v4}, Lcom/samsung/app/honeyspace/edge/controller/ScreenStateBrRegister;->getPendingIntent(Landroid/content/Context;Ljava/lang/String;)Landroid/app/PendingIntent;

    move-result-object v4

    invoke-virtual {v0, v5, v4}, Lcom/samsung/android/sepunion/SemEventDelegationManager;->unregisterIntentFilter(Landroid/content/IntentFilter;Landroid/app/PendingIntent;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method
