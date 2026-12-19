.class public final Lcom/samsung/android/rubin/sdk/module/fence/model/ContextFenceConstant$Intent;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/android/rubin/sdk/module/fence/model/ContextFenceConstant;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Intent"
.end annotation


# static fields
.field public static final ACTION_CONTEXT_FENCE_STATUS_CHANGED:Ljava/lang/String; = "com.samsung.android.rubin.fence.CONTEXT_FENCE_STATUS_CHANGED"

.field public static final INSTANCE:Lcom/samsung/android/rubin/sdk/module/fence/model/ContextFenceConstant$Intent;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/samsung/android/rubin/sdk/module/fence/model/ContextFenceConstant$Intent;

    invoke-direct {v0}, Lcom/samsung/android/rubin/sdk/module/fence/model/ContextFenceConstant$Intent;-><init>()V

    sput-object v0, Lcom/samsung/android/rubin/sdk/module/fence/model/ContextFenceConstant$Intent;->INSTANCE:Lcom/samsung/android/rubin/sdk/module/fence/model/ContextFenceConstant$Intent;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
