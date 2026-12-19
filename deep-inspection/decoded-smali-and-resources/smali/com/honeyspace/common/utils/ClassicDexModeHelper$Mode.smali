.class public abstract Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/common/utils/ClassicDexModeHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Mode"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode$DUAL;,
        Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode$ENTERING;,
        Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode$EXITING;,
        Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode$NONE;,
        Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode$STANDALONE;
    }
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
    invoke-direct {p0}, Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode;-><init>()V

    return-void
.end method
