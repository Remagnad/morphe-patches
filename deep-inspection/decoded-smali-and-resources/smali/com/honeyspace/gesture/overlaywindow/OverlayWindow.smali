.class public interface abstract Lcom/honeyspace/gesture/overlaywindow/OverlayWindow;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/gesture/overlaywindow/OverlayWindow$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/gesture/overlaywindow/OverlayWindow$Companion;

.field public static final LEASH:I = 0x0

.field public static final S_GESTURE:I = 0x1


# direct methods
.method static constructor <clinit>()V
    .locals 1

    sget-object v0, Lcom/honeyspace/gesture/overlaywindow/OverlayWindow$Companion;->$$INSTANCE:Lcom/honeyspace/gesture/overlaywindow/OverlayWindow$Companion;

    sput-object v0, Lcom/honeyspace/gesture/overlaywindow/OverlayWindow;->Companion:Lcom/honeyspace/gesture/overlaywindow/OverlayWindow$Companion;

    return-void
.end method


# virtual methods
.method public abstract addOverlayWindow(III)V
.end method

.method public abstract removeOverlayWindow()V
.end method

.method public abstract updateOverlayWindow()V
.end method
