.class public interface abstract Lcom/honeyspace/ui/common/touch/TouchIntercept;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/touch/TouchIntercept$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/ui/common/touch/TouchIntercept$Companion;

.field public static final HORIZONTAL:I = 0x1

.field public static final VERTICAL:I


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/touch/TouchIntercept$Companion;->$$INSTANCE:Lcom/honeyspace/ui/common/touch/TouchIntercept$Companion;

    sput-object v0, Lcom/honeyspace/ui/common/touch/TouchIntercept;->Companion:Lcom/honeyspace/ui/common/touch/TouchIntercept$Companion;

    return-void
.end method


# virtual methods
.method public abstract canTouchToMinusOnePage(Landroid/graphics/PointF;)Z
.end method

.method public abstract touchInWidget(ILandroid/graphics/PointF;)Z
.end method
