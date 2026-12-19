.class public interface abstract Lcom/honeyspace/ui/common/drag/OutlineBitmapProvider;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/drag/OutlineBitmapProvider$DefaultImpls;
    }
.end annotation


# virtual methods
.method public abstract getCenterPosition()Landroid/graphics/Point;
.end method

.method public abstract getOutlineBitmap(I)Landroid/graphics/Bitmap;
.end method

.method public abstract getRequestedSizeOutlineBitmap(III)Landroid/graphics/Bitmap;
.end method
