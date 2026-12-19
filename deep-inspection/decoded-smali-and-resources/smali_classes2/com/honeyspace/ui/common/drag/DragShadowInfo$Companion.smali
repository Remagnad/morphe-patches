.class public final Lcom/honeyspace/ui/common/drag/DragShadowInfo$Companion;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/ui/common/drag/DragShadowInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation


# static fields
.field static final synthetic $$INSTANCE:Lcom/honeyspace/ui/common/drag/DragShadowInfo$Companion;

.field public static final MAX_SHADOW_COUNT:I = 0x5


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/ui/common/drag/DragShadowInfo$Companion;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/drag/DragShadowInfo$Companion;-><init>()V

    sput-object v0, Lcom/honeyspace/ui/common/drag/DragShadowInfo$Companion;->$$INSTANCE:Lcom/honeyspace/ui/common/drag/DragShadowInfo$Companion;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
