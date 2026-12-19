.class public final Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode$NONE;
.super Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "NONE"
.end annotation


# static fields
.field public static final INSTANCE:Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode$NONE;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode$NONE;

    invoke-direct {v0}, Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode$NONE;-><init>()V

    sput-object v0, Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode$NONE;->INSTANCE:Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode$NONE;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode;-><init>(Lkotlin/jvm/internal/f;)V

    return-void
.end method
