.class public Lcom/android/systemui/shared/launcher/ThreadedRendererCompat;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final EGL_CONTEXT_PRIORITY_HIGH_IMG:I


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    sget v0, Landroid/view/ThreadedRenderer;->EGL_CONTEXT_PRIORITY_HIGH_IMG:I

    sput v0, Lcom/android/systemui/shared/launcher/ThreadedRendererCompat;->EGL_CONTEXT_PRIORITY_HIGH_IMG:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static setContextPriority(I)V
    .locals 0

    invoke-static {p0}, Landroid/view/ThreadedRenderer;->setContextPriority(I)V

    return-void
.end method
