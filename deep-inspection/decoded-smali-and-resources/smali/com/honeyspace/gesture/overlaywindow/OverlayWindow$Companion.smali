.class public final Lcom/honeyspace/gesture/overlaywindow/OverlayWindow$Companion;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/gesture/overlaywindow/OverlayWindow;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation


# static fields
.field static final synthetic $$INSTANCE:Lcom/honeyspace/gesture/overlaywindow/OverlayWindow$Companion;

.field public static final LEASH:I = 0x0

.field public static final S_GESTURE:I = 0x1


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/gesture/overlaywindow/OverlayWindow$Companion;

    invoke-direct {v0}, Lcom/honeyspace/gesture/overlaywindow/OverlayWindow$Companion;-><init>()V

    sput-object v0, Lcom/honeyspace/gesture/overlaywindow/OverlayWindow$Companion;->$$INSTANCE:Lcom/honeyspace/gesture/overlaywindow/OverlayWindow$Companion;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
