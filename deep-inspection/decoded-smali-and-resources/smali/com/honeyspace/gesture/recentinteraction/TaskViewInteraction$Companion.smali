.class public final Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction$Companion;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/f;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final getTASK_CHANGER_TOGGLE()Lcom/honeyspace/sdk/source/entity/SettingsKey;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/honeyspace/sdk/source/entity/SettingsKey<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    invoke-static {}, Lcom/honeyspace/gesture/recentinteraction/TaskViewInteraction;->access$getTASK_CHANGER_TOGGLE$cp()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object p0

    return-object p0
.end method
