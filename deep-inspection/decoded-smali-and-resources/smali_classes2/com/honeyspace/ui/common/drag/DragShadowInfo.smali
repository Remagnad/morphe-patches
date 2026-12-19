.class public interface abstract Lcom/honeyspace/ui/common/drag/DragShadowInfo;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/drag/DragShadowInfo$Companion;,
        Lcom/honeyspace/ui/common/drag/DragShadowInfo$DefaultImpls;,
        Lcom/honeyspace/ui/common/drag/DragShadowInfo$Style;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/ui/common/drag/DragShadowInfo$Companion;

.field public static final MAX_SHADOW_COUNT:I = 0x5


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/drag/DragShadowInfo$Companion;->$$INSTANCE:Lcom/honeyspace/ui/common/drag/DragShadowInfo$Companion;

    sput-object v0, Lcom/honeyspace/ui/common/drag/DragShadowInfo;->Companion:Lcom/honeyspace/ui/common/drag/DragShadowInfo$Companion;

    return-void
.end method


# virtual methods
.method public abstract getBadgeUpdater()Lum/e;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lum/e;"
        }
    .end annotation
.end method

.method public abstract getDiffPoint()Landroid/graphics/Point;
.end method

.method public abstract getImageSize()I
.end method

.method public abstract getImages()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/graphics/drawable/Drawable;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getStyle()Lcom/honeyspace/ui/common/drag/DragShadowInfo$Style;
.end method
