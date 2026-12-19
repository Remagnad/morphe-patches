.class public interface abstract Lcom/honeyspace/gesture/region/RegionManager;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/gesture/region/RegionManager$RegionType;
    }
.end annotation


# virtual methods
.method public abstract contains(FF)Z
.end method

.method public abstract getDisableQuickSwitchRegion()Landroid/graphics/RectF;
.end method

.method public abstract getInsensitiveRegion()Landroid/graphics/RectF;
.end method

.method public abstract getRegion()Landroid/graphics/RectF;
.end method

.method public abstract getRegionPosition()Lcom/honeyspace/gesture/region/RegionPosition;
.end method

.method public abstract getRegionType(FF)Lcom/honeyspace/gesture/region/RegionManager$RegionType;
.end method

.method public abstract getRegionType(FFI)Lcom/honeyspace/gesture/region/RegionManager$RegionType;
.end method

.method public abstract resetSwipeRegion(Lcom/honeyspace/gesture/entity/DeviceState;)V
.end method
