.class public final Lcom/samsung/android/rubin/sdk/module/fence/model/ContextFenceConstant$Extra;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/android/rubin/sdk/module/fence/model/ContextFenceConstant;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Extra"
.end annotation


# static fields
.field public static final EXTRA_CONTEXT_FENCE_EXPIRATION_TIME:Ljava/lang/String; = "context_fence_expiration_time"

.field public static final EXTRA_CONTEXT_FENCE_KEY:Ljava/lang/String; = "context_fence_key"

.field public static final EXTRA_CONTEXT_FENCE_STATUS:Ljava/lang/String; = "context_fence_status"

.field public static final EXTRA_KEY_REQUEST:Ljava/lang/String; = "request"

.field public static final EXTRA_KEY_RESULT:Ljava/lang/String; = "result"

.field public static final EXTRA_REGISTERED_CONTEXT_FENCES:Ljava/lang/String; = "registered_context_fences"

.field public static final INSTANCE:Lcom/samsung/android/rubin/sdk/module/fence/model/ContextFenceConstant$Extra;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/samsung/android/rubin/sdk/module/fence/model/ContextFenceConstant$Extra;

    invoke-direct {v0}, Lcom/samsung/android/rubin/sdk/module/fence/model/ContextFenceConstant$Extra;-><init>()V

    sput-object v0, Lcom/samsung/android/rubin/sdk/module/fence/model/ContextFenceConstant$Extra;->INSTANCE:Lcom/samsung/android/rubin/sdk/module/fence/model/ContextFenceConstant$Extra;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
