.class public interface abstract Lcom/honeyspace/gesture/region/TouchRegion;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/gesture/region/TouchRegion$Companion;,
        Lcom/honeyspace/gesture/region/TouchRegion$DefaultImpls;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/gesture/region/TouchRegion$Companion;

.field public static final DEFAULT_NAVBAR_VALUE:I = 0x30


# direct methods
.method static constructor <clinit>()V
    .locals 1

    sget-object v0, Lcom/honeyspace/gesture/region/TouchRegion$Companion;->$$INSTANCE:Lcom/honeyspace/gesture/region/TouchRegion$Companion;

    sput-object v0, Lcom/honeyspace/gesture/region/TouchRegion;->Companion:Lcom/honeyspace/gesture/region/TouchRegion$Companion;

    return-void
.end method


# virtual methods
.method public abstract getDisableQuickSwitchRegion()Landroid/graphics/RectF;
.end method

.method public abstract getInsensitiveRegion()Landroid/graphics/RectF;
.end method

.method public abstract getNaviMode()Lcom/honeyspace/sdk/NaviMode;
.end method

.method public abstract getRegionPosition()Lcom/honeyspace/gesture/region/RegionPosition;
.end method

.method public abstract getRegionType(FF)Lcom/honeyspace/gesture/region/RegionManager$RegionType;
.end method

.method public abstract getTouchRegionRectF()Landroid/graphics/RectF;
.end method

.method public abstract setRegionPosition(Lcom/honeyspace/gesture/region/RegionPosition;)V
.end method

.method public abstract setTouchRegionRectF(Landroid/graphics/RectF;)V
.end method

.method public abstract updateRegion(Lcom/honeyspace/gesture/entity/DeviceState;)V
.end method
