.class public final Lcom/honeyspace/gesture/usecase/TopTaskUseCase$Companion;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/gesture/usecase/TopTaskUseCase;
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
    invoke-direct {p0}, Lcom/honeyspace/gesture/usecase/TopTaskUseCase$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final getINVALID()Landroid/app/ActivityManager$RunningTaskInfo;
    .locals 0

    invoke-static {}, Lcom/honeyspace/gesture/usecase/TopTaskUseCase;->access$getINVALID$cp()Landroid/app/ActivityManager$RunningTaskInfo;

    move-result-object p0

    return-object p0
.end method
