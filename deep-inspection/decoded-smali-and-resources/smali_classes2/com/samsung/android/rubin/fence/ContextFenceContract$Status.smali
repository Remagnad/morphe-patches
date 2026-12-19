.class public final Lcom/samsung/android/rubin/fence/ContextFenceContract$Status;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/android/rubin/fence/ContextFenceContract;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Status"
.end annotation


# static fields
.field public static final CONTEXT_FENCE_IN:I = 0x1

.field public static final CONTEXT_FENCE_OUT:I = 0x0

.field public static final CONTEXT_FENCE_STOP:I = -0x1

.field public static final INSTANCE:Lcom/samsung/android/rubin/fence/ContextFenceContract$Status;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/samsung/android/rubin/fence/ContextFenceContract$Status;

    invoke-direct {v0}, Lcom/samsung/android/rubin/fence/ContextFenceContract$Status;-><init>()V

    sput-object v0, Lcom/samsung/android/rubin/fence/ContextFenceContract$Status;->INSTANCE:Lcom/samsung/android/rubin/fence/ContextFenceContract$Status;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
