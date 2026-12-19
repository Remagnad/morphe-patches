.class public final Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$Companion;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;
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
    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final getTASK_CHANGER_CIRCULAR_LIST()Lcom/honeyspace/sdk/source/entity/SettingsKey;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/honeyspace/sdk/source/entity/SettingsKey<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    invoke-static {}, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->access$getTASK_CHANGER_CIRCULAR_LIST$cp()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object p0

    return-object p0
.end method

.method public final getTASK_CHANGER_SEARCH_BAR()Lcom/honeyspace/sdk/source/entity/SettingsKey;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/honeyspace/sdk/source/entity/SettingsKey<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    invoke-static {}, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->access$getTASK_CHANGER_SEARCH_BAR$cp()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object p0

    return-object p0
.end method
